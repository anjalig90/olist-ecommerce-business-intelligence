import sqlite3,csv,json
from pathlib import Path
root=Path(__file__).resolve().parents[1]
# Each question is an independently executable aggregation, not a causal claim.
questions=[]
for group,label in [('month','purchase month'),('customer_state','customer state'),('order_status','order status')]:
 for expr,metric in [('COUNT(*)','order count'),('COUNT(DISTINCT customer_unique_id)','unique customers'),('SUM(gmv)','merchandise value'),('SUM(freight)','freight value'),('SUM(payment_value)','recorded payments'),('AVG(gmv)','mean merchandise value per order with items'),('AVG(review_score)','mean order review'),('SUM(items)','item count'),('SUM(CASE WHEN gmv IS NULL THEN 1 ELSE 0 END)','orders missing items'),('SUM(CASE WHEN payment_value IS NULL THEN 1 ELSE 0 END)','orders missing payments')]:
  questions.append((f'What is {metric} by {label}?',f'SELECT {group}, {expr} AS value FROM fact_order GROUP BY {group} ORDER BY {group}'))
for group,label in [('month','purchase month'),('customer_state','customer state')]:
 for expr,metric in [('AVG(late)','late delivery fraction'),('AVG(delivery_days)','mean delivery days'),('COUNT(*)','delivered order count'),('AVG(review_score)','mean delivered review'),('SUM(gmv)','delivered merchandise value')]:
  questions.append((f'What is {metric} by {label} for delivered orders?',f"SELECT {group}, {expr} AS value FROM fact_order WHERE order_status='delivered' GROUP BY {group} ORDER BY {group}"))
for group in ['category','seller_id']:
 for expr,metric in [('SUM(price)','merchandise value'),('COUNT(*)','item count'),('COUNT(DISTINCT order_id)','orders'),('AVG(price)','mean item price'),('SUM(freight_value)','freight value')]:
  questions.append((f'What is {metric} by {group}?',f'SELECT {group}, {expr} AS value FROM fact_item GROUP BY {group} ORDER BY value DESC'))
for expr,metric in [('SUM(payment_value)','payment value'),('COUNT(*)','payment records'),('COUNT(DISTINCT order_id)','orders'),('AVG(payment_value)','mean payment'),('AVG(payment_installments)','mean installments')]:
 questions.append((f'What is {metric} by payment type?',f'SELECT payment_type, {expr} AS value FROM fact_payment GROUP BY payment_type ORDER BY value DESC'))
with sqlite3.connect(root/'analytics.sqlite') as c, (root/'reports/questions.csv').open('w') as f:
 w=csv.writer(f);w.writerow(['id','question','group','value']); sql=[]; summary=[]
 for n,(q,s) in enumerate(questions,1):
  rows=c.execute(s).fetchall(); assert rows; w.writerows((n,q,*r) for r in rows); sql.append(f'-- {n}. {q}\n{s};'); summary.append({'id':n,'question':q,'groups':len(rows),'sample':rows[:3]})
 (root/'sql/business_questions.sql').write_text('\n\n'.join(sql)); (root/'reports/question_index.json').write_text(json.dumps(summary,indent=2))
 print(f'{len(questions)} queries executed successfully')
