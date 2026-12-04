import sqlite3, json, time, statistics, sys
from pathlib import Path
import pandas as pd
ROOT=Path(__file__).resolve().parents[1]
def quality(db):
    checks={}
    for table,keys in [('fact_order','order_id'),('fact_item','order_id,order_item_id'),('fact_payment','order_id,payment_sequential')]:
        checks[table+'_duplicate_keys']=db.execute(f'SELECT COUNT(*) FROM (SELECT {keys} FROM {table} GROUP BY {keys} HAVING COUNT(*)>1)').fetchone()[0]
    for table in ['fact_item','fact_payment']:
        checks[table+'_orphans']=db.execute(f'SELECT COUNT(*) FROM {table} f LEFT JOIN fact_order o USING(order_id) WHERE o.order_id IS NULL').fetchone()[0]
    for col,table,source in [('gmv','fact_item','price'),('freight','fact_item','freight_value'),('payment_value','fact_payment','payment_value')]:
        checks[col+'_reconciliation_failed']=int(abs(db.execute(f'SELECT SUM({col}) FROM fact_order').fetchone()[0]-db.execute(f'SELECT SUM({source}) FROM {table}').fetchone()[0])>0.01)
    return checks
def rfm(db):
    d=pd.read_sql_query("SELECT customer_unique_id,MAX(order_purchase_timestamp) last_purchase,COUNT(*) frequency,SUM(gmv) monetary FROM fact_order WHERE order_status='delivered' AND customer_unique_id IS NOT NULL GROUP BY customer_unique_id",db)
    dates=pd.to_datetime(d.last_purchase); d['recency']=(dates.max()-dates).dt.days
    for col,ascending in [('recency',False),('frequency',True),('monetary',True)]:
        d[col+'_score']=(d[col].rank(pct=True,ascending=ascending,method='average')*5).apply(lambda x: min(5,max(1,int(__import__('math').ceil(x)))) if pd.notna(x) else None)
    d['segment']='Other'
    d.loc[d.recency_score<=2,'segment']='At risk'
    d.loc[(d.recency_score>=4)&(d.frequency>1),'segment']='Recent repeat'
    d.loc[(d.recency_score>=4)&(d.frequency==1),'segment']='Recent single'
    return d
def benchmark(db):
    q="SELECT SUM(gmv) FROM fact_order WHERE month=? AND order_status='delivered'"
    month=db.execute('SELECT month FROM fact_order GROUP BY month ORDER BY COUNT(*) DESC LIMIT 1').fetchone()[0]
    def measure():
        plan=db.execute('EXPLAIN QUERY PLAN '+q,(month,)).fetchall()
        times=[]
        for _ in range(11):
            t=time.perf_counter(); result=db.execute(q,(month,)).fetchone(); times.append(time.perf_counter()-t)
        return {'median_ms':statistics.median(times[1:])*1000,'plan':plan,'result':result}
    db.execute('DROP INDEX IF EXISTS idx_order_month_status')
    before=measure()
    db.execute('CREATE INDEX idx_order_month_status ON fact_order(month,order_status)')
    after=measure()
    assert before['result']==after['result']
    return {'month':month,'before':before,'after':after,'note':'Warm-cache local benchmark; timing varies by machine.'}
if __name__=='__main__':
    with sqlite3.connect(ROOT/'analytics.sqlite') as db:
        checks=quality(db)
        (ROOT/'reports/quality_checks.json').write_text(json.dumps(checks,indent=2))
        if any(checks.values()): sys.exit('Quality gate failed: '+str(checks))
        d=rfm(db)
        d.groupby('segment').agg(customers=('customer_unique_id','size'),gmv=('monetary','sum'),mean_recency=('recency','mean')).to_csv(ROOT/'reports/rfm_summary.csv')
        (ROOT/'reports/sql_benchmark.json').write_text(json.dumps(benchmark(db),indent=2))
