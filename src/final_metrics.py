from pathlib import Path
import sqlite3, pandas as pd, numpy as np, json, time, statistics
ROOT=Path(__file__).resolve().parents[1]
def run(db):
 d=pd.read_sql_query("SELECT customer_unique_id,order_id,order_purchase_timestamp,gmv,late FROM fact_order WHERE order_status='delivered'",db)
 d['date']=pd.to_datetime(d.order_purchase_timestamp); d['month']=d.date.dt.to_period('M'); d['cohort']=d.groupby('customer_unique_id').month.transform('min'); d['age']=(d.month-d.cohort).apply(lambda x:x.n)
 last=d.month.max(); counts=d.groupby(['cohort','age']).customer_unique_id.nunique(); sizes=d.groupby('cohort').customer_unique_id.nunique(); rows=[]
 for c,n in sizes.items():
  for age in range((last-c).n+1): rows.append((str(c),age,int(counts.get((c,age),0)),int(n),100*counts.get((c,age),0)/n))
 cohort=pd.DataFrame(rows,columns=['cohort','age_months','buyers','cohort_size','retention_pct']); assert cohort.retention_pct.between(0,100).all(); assert (cohort.query('age_months==0').retention_pct==100).all()
 r=d.groupby('customer_unique_id').agg(last=('date','max'),frequency=('order_id','size'),monetary=('gmv','sum')); r['recency']=(d.date.max()-r['last']).dt.days
 for col,asc in [('recency',False),('frequency',True),('monetary',True)]: r[col+'_score']=np.ceil(r[col].rank(pct=True,ascending=asc,method='average')*5).clip(1,5).astype(int)
 r['segment']=np.select([(r.recency_score>=4)&(r.frequency>1),(r.recency_score>=4)&(r.frequency==1),r.recency_score<=2],['Recent repeat','Recent single','At risk'],default='Other'); summary=r.groupby('segment').agg(customers=('frequency','size'),gmv=('monetary','sum'),mean_recency=('recency','mean')).reset_index(); assert summary.customers.sum()==len(r)
 m=pd.read_sql_query("SELECT month,SUM(gmv) gmv FROM fact_order GROUP BY month ORDER BY month",db).set_index('month').gmv.loc['2017-01':'2018-08']; f=pd.DataFrame({'actual':m,'naive':m.shift(1),'rolling3':m.shift(1).rolling(3).mean()}).loc['2017-07':]; assert f.notna().all().all()
 q='SELECT SUM(gmv) FROM fact_order WHERE month=? AND order_status=?'; args=('2018-05','delivered'); db.execute('DROP INDEX IF EXISTS idx_final_month_status')
 def measure():
  plan=db.execute('EXPLAIN QUERY PLAN '+q,args).fetchall(); ts=[]
  for _ in range(21):
   t=time.perf_counter(); value=db.execute(q,args).fetchone()[0]; ts.append((time.perf_counter()-t)*1000)
  return {'plan':plan,'median_ms':statistics.median(ts[1:]),'value':value}
 before=measure(); db.execute('CREATE INDEX idx_final_month_status ON fact_order(month,order_status)'); after=measure(); assert np.isclose(before['value'],after['value']); db.execute('DROP INDEX idx_final_month_status')
 quality={'orders':db.execute('SELECT COUNT(*) FROM fact_order').fetchone()[0],'duplicate_orders':db.execute('SELECT COUNT(*)-COUNT(DISTINCT order_id) FROM fact_order').fetchone()[0],'missing_gmv':db.execute('SELECT COUNT(*) FROM fact_order WHERE gmv IS NULL').fetchone()[0],'missing_payment':db.execute('SELECT COUNT(*) FROM fact_order WHERE payment_value IS NULL').fetchone()[0],'invalid_late_flags':db.execute('SELECT COUNT(*) FROM fact_order WHERE late NOT IN (0,1)').fetchone()[0]}; assert quality['duplicate_orders']==quality['invalid_late_flags']==0
 g=d.gmv.dropna(); q1,q3=g.quantile([.25,.75]); cutoff=q3+1.5*(q3-q1); anomalies={'method':'upper IQR fence, review flags not fraud','cutoff_brl':float(cutoff),'flagged':int((g>cutoff).sum()),'eligible':len(g)}
 result={'benchmark':{'before':before,'after':after,'note':'20 warm-cache measurements; machine-specific'},'quality':quality,'anomalies':anomalies,'forecast_mae':{x:float((f.actual-f[x]).abs().mean()) for x in ['naive','rolling3']},'forecast_months':len(f),'cohort_note':'Latest month may be partial; observed calendar periods only','clv_scenario':{'observed_mean_delivered_gmv_per_buyer':float(r.monetary.mean()),'note':'Historical value proxy, not future CLV or profit'}}
 return cohort,summary,f,result
if __name__=='__main__':
 with sqlite3.connect(ROOT/'analytics.sqlite') as db: c,r,f,j=run(db)
 for name,frame in [('cohort_complete',c),('rfm_percentile',r),('forecast_extended',f.reset_index())]: frame.to_csv(ROOT/'reports'/f'{name}.csv',index=False)
 (ROOT/'reports/final_validation.json').write_text(json.dumps(j,indent=2)); print(json.dumps(j,indent=2)); print(r.to_string(index=False))
