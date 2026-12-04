-- A1 Monthly growth and trailing average; missing months remain missing.
WITH m AS (SELECT month,SUM(gmv) gmv FROM fact_order GROUP BY month), w AS (SELECT *,LAG(gmv) OVER(ORDER BY month) prior,AVG(gmv) OVER(ORDER BY month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) trailing FROM m)
SELECT *,100.0*(gmv-prior)/NULLIF(prior,0) growth_pct FROM w ORDER BY month;
-- A2 Category Pareto contribution.
WITH c AS (SELECT category,SUM(price) gmv FROM fact_item GROUP BY category)
SELECT *,100.0*gmv/NULLIF(SUM(gmv) OVER(),0) share_pct,100.0*SUM(gmv) OVER(ORDER BY gmv DESC,category ROWS UNBOUNDED PRECEDING)/NULLIF(SUM(gmv) OVER(),0) cumulative_pct FROM c ORDER BY gmv DESC,category;
-- A3 Seller ranking within category.
WITH s AS (SELECT category,seller_id,SUM(price) gmv FROM fact_item GROUP BY category,seller_id), ranked AS (SELECT *,DENSE_RANK() OVER(PARTITION BY category ORDER BY gmv DESC) seller_rank FROM s)
SELECT * FROM ranked WHERE seller_rank<=5 ORDER BY category,seller_rank,seller_id;
-- A4 Delivered buyer cohort activity, observed periods only.
WITH activity AS (SELECT DISTINCT customer_unique_id,month FROM fact_order WHERE order_status='delivered'), firsts AS (SELECT customer_unique_id,MIN(month) cohort FROM activity GROUP BY customer_unique_id), counts AS (SELECT f.cohort,a.month,COUNT(*) buyers FROM activity a JOIN firsts f USING(customer_unique_id) GROUP BY f.cohort,a.month), sizes AS (SELECT cohort,COUNT(*) cohort_size FROM firsts GROUP BY cohort)
SELECT c.*,s.cohort_size,100.0*c.buyers/s.cohort_size retention_pct FROM counts c JOIN sizes s USING(cohort) ORDER BY cohort,month;
-- A5 Order-level reconciliation exceptions without fanout.
WITH i AS (SELECT order_id,SUM(price+freight_value) expected FROM fact_item GROUP BY order_id), p AS (SELECT order_id,SUM(payment_value) paid FROM fact_payment GROUP BY order_id)
SELECT o.order_id,i.expected,p.paid,p.paid-i.expected difference FROM fact_order o LEFT JOIN i USING(order_id) LEFT JOIN p USING(order_id) WHERE i.expected IS NULL OR p.paid IS NULL OR ABS(p.paid-i.expected)>1 ORDER BY ABS(p.paid-i.expected) DESC,o.order_id;
