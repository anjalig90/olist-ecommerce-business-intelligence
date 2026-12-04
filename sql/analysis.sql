SELECT order_status, COUNT(*) AS orders, ROUND(SUM(gmv),2) AS gmv FROM fact_order GROUP BY order_status ORDER BY orders DESC;
SELECT month, COUNT(*) AS orders, ROUND(SUM(gmv),2) AS gmv FROM fact_order GROUP BY month ORDER BY month;
SELECT category, ROUND(SUM(price),2) AS gmv FROM fact_item GROUP BY category ORDER BY gmv DESC LIMIT 10;
SELECT payment_type, ROUND(SUM(payment_value),2) AS payments FROM fact_payment GROUP BY payment_type ORDER BY payments DESC;
SELECT late, COUNT(review_score) AS reviewed_orders, AVG(review_score) AS mean_review FROM fact_order WHERE order_status='delivered' AND late IS NOT NULL GROUP BY late;
