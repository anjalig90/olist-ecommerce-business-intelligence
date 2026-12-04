import sqlite3,csv,json
from pathlib import Path
root=Path(__file__).resolve().parents[1]
qs=[]
def add(q,s): qs.append((q,s))
# Five operationally distinct cuts, each with 19 measures.
for label,group in [('purchase weekday',"strftime('%w',order_purchase_timestamp)"),('purchase hour',"strftime('%H',order_purchase_timestamp)"),('basket size',"CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END"),('customer purchase frequency',"CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END"),('merchandise value band',"CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END")]:
 base='fact_order' if label!='customer purchase frequency' else '(SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f)'
 for metric,expr in [('cancellation fraction',"AVG(order_status='canceled')"),('unavailable fraction',"AVG(order_status='unavailable')"),('delivery completion fraction',"AVG(order_status='delivered')"),('mean freight charge','AVG(freight)'),('mean recorded payment','AVG(payment_value)'),('freight to merchandise ratio','SUM(freight)/NULLIF(SUM(gmv),0)'),('mean basket units','AVG(items)'),('share with low reviews','AVG(CASE WHEN review_score IS NOT NULL THEN review_score<=2 END)'),('share with high reviews','AVG(CASE WHEN review_score IS NOT NULL THEN review_score>=4 END)'),('review coverage','AVG(review_score IS NOT NULL)'),('late fraction among delivered',"AVG(CASE WHEN order_status='delivered' THEN late END)"),('mean delivered transit days',"AVG(CASE WHEN order_status='delivered' THEN delivery_days END)"),('share delivered within seven days',"AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days<=7 END)"),('share delivered after 30 days',"AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days>30 END)"),('mean approval hours',"AVG((julianday(order_approved_at)-julianday(order_purchase_timestamp))*24)"),('mean carrier handoff days',"AVG(julianday(order_delivered_carrier_date)-julianday(order_approved_at))"),('mean carrier transit days',"AVG(julianday(order_delivered_customer_date)-julianday(order_delivered_carrier_date))"),('share with payment discrepancy above one BRL',"AVG(CASE WHEN payment_value IS NOT NULL AND gmv IS NOT NULL THEN ABS(payment_value-gmv-freight)>1 END)"),('mean payment discrepancy','AVG(payment_value-gmv-freight)')]:
  add(f'What is {metric} by {label}?',f'SELECT {group} AS segment, {expr} AS value FROM {base} GROUP BY 1 ORDER BY 1')
assert len(qs)==95
with sqlite3.connect(root/'analytics.sqlite') as c,(root/'reports/advanced_answers.csv').open('w') as f:
 w=csv.writer(f);w.writerow(['id','question','segment','value']); summary=[]
 for n,(q,s) in enumerate(qs,56):
  rows=c.execute(s).fetchall();assert rows;w.writerows((n,q,*r) for r in rows);summary.append({'id':n,'question':q,'rows':len(rows),'sample':rows[:3]})
(root/'sql/advanced_questions.sql').write_text('\n\n'.join(f'-- {n}. {q}\n{s};' for n,(q,s) in enumerate(qs,56)))
(root/'reports/advanced_index.json').write_text(json.dumps(summary,indent=2));print('95 additional queries executed;',sum(x['rows'] for x in summary),'result rows')
