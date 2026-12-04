import pandas as pd, numpy as np, zipfile, sys, json, sqlite3
from pathlib import Path
from scipy.stats import mannwhitneyu
root=Path(__file__).resolve().parents[1]; out=root/'reports'; out.mkdir(exist_ok=True)
with zipfile.ZipFile(sys.argv[1]) as z:
 t={Path(n).stem.replace('olist_','').replace('_dataset',''):pd.read_csv(z.open(n)) for n in z.namelist() if n.endswith('.csv')}
o=t['orders'].merge(t['customers'],on='customer_id',validate='many_to_one'); i=t['order_items']; p=t['order_payments']; r=t['order_reviews'];
for c in [c for c in o if 'timestamp' in c or 'date' in c]: o[c]=pd.to_datetime(o[c],errors='coerce')
a=i.groupby('order_id').agg(gmv=('price','sum'),freight=('freight_value','sum'),items=('order_item_id','size')); b=p.groupby('order_id').payment_value.sum(); c=r.groupby('order_id').review_score.mean()
f=o.join(a,on='order_id').join(b,on='order_id').join(c,on='order_id'); f['month']=f.order_purchase_timestamp.dt.to_period('M').astype(str); f['delivery_days']=(f.order_delivered_customer_date-f.order_purchase_timestamp).dt.total_seconds()/86400; f['late']=np.where(f.order_delivered_customer_date.notna() & f.order_estimated_delivery_date.notna(),(f.order_delivered_customer_date>f.order_estimated_delivery_date).astype(int),np.nan)
d=f[f.order_status.eq('delivered')].copy(); assert len(f)==len(t['orders']); assert np.isclose(f.gmv.sum(),i.price.sum()); assert np.isclose(f.payment_value.sum(),p.payment_value.sum()); assert np.isclose(f.freight.sum(),i.freight_value.sum())
monthly=f.groupby('month').agg(orders=('order_id','size'),gmv=('gmv','sum'),payments=('payment_value','sum')); monthly.to_csv(out/'monthly.csv');
state=d.groupby('customer_state').agg(orders=('order_id','size'),gmv=('gmv','sum'),late_rate=('late','mean'),review=('review_score','mean')); state.to_csv(out/'states.csv');
cat=i.merge(t['products'],on='product_id',validate='many_to_one').merge(t['product_category_name_translation'],on='product_category_name',how='left',validate='many_to_one'); cat['category']=cat.product_category_name_english.fillna('Unknown'); cat.groupby('category').agg(gmv=('price','sum'),items=('order_item_id','size')).sort_values('gmv',ascending=False).to_csv(out/'categories.csv');
i.groupby('seller_id').agg(gmv=('price','sum'),orders=('order_id','nunique')).sort_values('gmv',ascending=False).to_csv(out/'sellers.csv'); p.groupby('payment_type').agg(value=('payment_value','sum'),transactions=('order_id','size')).to_csv(out/'payments.csv');
rfm=d.groupby('customer_unique_id').agg(last=('order_purchase_timestamp','max'),frequency=('order_id','size'),monetary=('gmv','sum')); rfm['recency_days']=(d.order_purchase_timestamp.max()-rfm['last']).dt.days; rfm['segment']=np.select([rfm.frequency.gt(1),rfm.recency_days.le(90)],['Repeat','Recent single'],default='Older single'); rfm.groupby('segment').agg(customers=('frequency','size'),gmv=('monetary','sum')).to_csv(out/'segments.csv');
x=d.loc[d.late.eq(1),'review_score'].dropna(); y=d.loc[d.late.eq(0),'review_score'].dropna(); test=mannwhitneyu(x,y,alternative='two-sided');
# Full calendar months only; chronological holdout, naive versus trailing 3-month average.
s=monthly.loc['2017-01':'2018-08','gmv']; actual=s.iloc[-3:]; pred1=s.shift(1).loc[actual.index]; pred3=s.shift(1).rolling(3).mean().loc[actual.index]; pd.DataFrame({'actual':actual,'naive':pred1,'rolling3':pred3}).to_csv(out/'forecast_holdout.csv');
metrics={'orders':len(f),'delivered':len(d),'unique_customers':int(f.customer_unique_id.nunique()),'gmv':float(f.gmv.sum()),'freight':float(f.freight.sum()),'payments':float(f.payment_value.sum()),'delivered_gmv':float(d.gmv.sum()),'late_rate_delivered_known':float(d.late.mean()),'median_delivery_days':float(d.delivery_days.median()),'repeat_customer_rate_delivered':float(rfm.frequency.gt(1).mean()),'late_review_mean':float(x.mean()),'on_time_review_mean':float(y.mean()),'late_review_n':len(x),'on_time_review_n':len(y),'mann_whitney_p':float(test.pvalue),'forecast_naive_mae':float((actual-pred1).abs().mean()),'forecast_rolling3_mae':float((actual-pred3).abs().mean()),'orders_without_items':int(f.gmv.isna().sum()),'orders_without_payments':int(f.payment_value.isna().sum()),'payment_minus_item_and_freight':float(f.payment_value.sum()-f.gmv.sum()-f.freight.sum())}; (out/'metrics.json').write_text(json.dumps(metrics,indent=2));
with sqlite3.connect(root/'analytics.sqlite') as db:
 f.to_sql('fact_order',db,if_exists='replace',index=False); cat.to_sql('fact_item',db,if_exists='replace',index=False); p.to_sql('fact_payment',db,if_exists='replace',index=False)
 for q in (root/'sql'/'analysis.sql').read_text().split(';'):
  if q.strip(): print(pd.read_sql_query(q,db).head().to_string(index=False))
print(json.dumps(metrics,indent=2))
