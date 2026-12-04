from pathlib import Path
import sqlite3,pandas as pd,numpy as np
ROOT=Path(__file__).resolve().parents[1]
def run(db):
    orders=pd.read_sql_query("SELECT * FROM fact_order WHERE order_status='delivered'",db)
    dates=pd.to_datetime(orders.order_purchase_timestamp); orders['purchase']=dates
    r=orders.groupby('customer_unique_id').agg(last=('purchase','max'),frequency=('order_id','size'),gmv=('gmv','sum'))
    r['recency']=(dates.max()-r['last']).dt.days
    r['segment']=np.select([r.frequency.gt(1)&r.recency.le(90),r.frequency.gt(1),r.recency.le(90)],['Recent repeat','Older repeat','Recent single'],default='Older single')
    summary=r.groupby('segment').agg(customers=('frequency','size'),gmv=('gmv','sum'),mean_recency=('recency','mean')).reset_index()
    assert summary.customers.sum()==len(r) and np.isclose(summary.gmv.sum(),orders.gmv.sum())
    basket=pd.read_sql_query("""WITH b AS (SELECT DISTINCT i.order_id,category FROM fact_item i JOIN fact_order o USING(order_id) WHERE o.order_status='delivered'), n AS (SELECT COUNT(DISTINCT order_id) n FROM b), counts AS (SELECT category,COUNT(*) c FROM b GROUP BY category), pairs AS (SELECT a.category a,b.category b,COUNT(*) pair_orders FROM b a JOIN b b ON a.order_id=b.order_id AND a.category<b.category GROUP BY a.category,b.category) SELECT a,b,pair_orders,1.0*pair_orders/n support,1.0*pair_orders/c1.c confidence_a_to_b,1.0*pair_orders*n/(c1.c*c2.c) lift FROM pairs JOIN counts c1 ON a=c1.category JOIN counts c2 ON b=c2.category CROSS JOIN n WHERE pair_orders>=10 ORDER BY pair_orders DESC,a,b""",db)
    assert basket.support.between(0,1).all() and basket.confidence_a_to_b.between(0,1).all()
    sellers=pd.read_sql_query("""WITH s AS (SELECT seller_id,order_id,SUM(price) gmv FROM fact_item GROUP BY seller_id,order_id) SELECT seller_id,COUNT(*) orders,SUM(s.gmv) gmv,AVG(o.late) late_rate,AVG(o.review_score) mean_review,COUNT(o.late) known_delivery FROM s JOIN fact_order o USING(order_id) WHERE o.order_status='delivered' GROUP BY seller_id HAVING COUNT(*)>=30 ORDER BY orders DESC,seller_id""",db)
    assert sellers.late_rate.dropna().between(0,1).all()
    journey=[]
    for a,b in [('order_purchase_timestamp','order_approved_at'),('order_approved_at','order_delivered_carrier_date'),('order_delivered_carrier_date','order_delivered_customer_date')]:
        days=(pd.to_datetime(orders[b],errors='coerce')-pd.to_datetime(orders[a],errors='coerce')).dt.total_seconds()/86400
        valid=days[days>=0]; journey.append({'stage':a+' to '+b,'valid':len(valid),'negative':int((days<0).sum()),'missing':int(days.isna().sum()),'median_days':valid.median(),'p90_days':valid.quantile(.9)})
    return {'analyst_rfm':summary,'market_basket':basket,'seller_scorecard':sellers,'journey':pd.DataFrame(journey)}
if __name__=='__main__':
    with sqlite3.connect(ROOT/'analytics.sqlite') as db:
        for name,d in run(db).items():
            d.to_csv(ROOT/'reports'/f'{name}.csv',index=False); print(name,len(d)); print(d.head(3).to_string(index=False))
