-- 1. What is order count by purchase month?
SELECT month, COUNT(*) AS value FROM fact_order GROUP BY month ORDER BY month;

-- 2. What is unique customers by purchase month?
SELECT month, COUNT(DISTINCT customer_unique_id) AS value FROM fact_order GROUP BY month ORDER BY month;

-- 3. What is merchandise value by purchase month?
SELECT month, SUM(gmv) AS value FROM fact_order GROUP BY month ORDER BY month;

-- 4. What is freight value by purchase month?
SELECT month, SUM(freight) AS value FROM fact_order GROUP BY month ORDER BY month;

-- 5. What is recorded payments by purchase month?
SELECT month, SUM(payment_value) AS value FROM fact_order GROUP BY month ORDER BY month;

-- 6. What is mean merchandise value per order with items by purchase month?
SELECT month, AVG(gmv) AS value FROM fact_order GROUP BY month ORDER BY month;

-- 7. What is mean order review by purchase month?
SELECT month, AVG(review_score) AS value FROM fact_order GROUP BY month ORDER BY month;

-- 8. What is item count by purchase month?
SELECT month, SUM(items) AS value FROM fact_order GROUP BY month ORDER BY month;

-- 9. What is orders missing items by purchase month?
SELECT month, SUM(CASE WHEN gmv IS NULL THEN 1 ELSE 0 END) AS value FROM fact_order GROUP BY month ORDER BY month;

-- 10. What is orders missing payments by purchase month?
SELECT month, SUM(CASE WHEN payment_value IS NULL THEN 1 ELSE 0 END) AS value FROM fact_order GROUP BY month ORDER BY month;

-- 11. What is order count by customer state?
SELECT customer_state, COUNT(*) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;

-- 12. What is unique customers by customer state?
SELECT customer_state, COUNT(DISTINCT customer_unique_id) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;

-- 13. What is merchandise value by customer state?
SELECT customer_state, SUM(gmv) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;

-- 14. What is freight value by customer state?
SELECT customer_state, SUM(freight) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;

-- 15. What is recorded payments by customer state?
SELECT customer_state, SUM(payment_value) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;

-- 16. What is mean merchandise value per order with items by customer state?
SELECT customer_state, AVG(gmv) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;

-- 17. What is mean order review by customer state?
SELECT customer_state, AVG(review_score) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;

-- 18. What is item count by customer state?
SELECT customer_state, SUM(items) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;

-- 19. What is orders missing items by customer state?
SELECT customer_state, SUM(CASE WHEN gmv IS NULL THEN 1 ELSE 0 END) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;

-- 20. What is orders missing payments by customer state?
SELECT customer_state, SUM(CASE WHEN payment_value IS NULL THEN 1 ELSE 0 END) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;

-- 21. What is order count by order status?
SELECT order_status, COUNT(*) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;

-- 22. What is unique customers by order status?
SELECT order_status, COUNT(DISTINCT customer_unique_id) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;

-- 23. What is merchandise value by order status?
SELECT order_status, SUM(gmv) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;

-- 24. What is freight value by order status?
SELECT order_status, SUM(freight) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;

-- 25. What is recorded payments by order status?
SELECT order_status, SUM(payment_value) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;

-- 26. What is mean merchandise value per order with items by order status?
SELECT order_status, AVG(gmv) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;

-- 27. What is mean order review by order status?
SELECT order_status, AVG(review_score) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;

-- 28. What is item count by order status?
SELECT order_status, SUM(items) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;

-- 29. What is orders missing items by order status?
SELECT order_status, SUM(CASE WHEN gmv IS NULL THEN 1 ELSE 0 END) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;

-- 30. What is orders missing payments by order status?
SELECT order_status, SUM(CASE WHEN payment_value IS NULL THEN 1 ELSE 0 END) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;

-- 31. What is late delivery fraction by purchase month for delivered orders?
SELECT month, AVG(late) AS value FROM fact_order WHERE order_status='delivered' GROUP BY month ORDER BY month;

-- 32. What is mean delivery days by purchase month for delivered orders?
SELECT month, AVG(delivery_days) AS value FROM fact_order WHERE order_status='delivered' GROUP BY month ORDER BY month;

-- 33. What is delivered order count by purchase month for delivered orders?
SELECT month, COUNT(*) AS value FROM fact_order WHERE order_status='delivered' GROUP BY month ORDER BY month;

-- 34. What is mean delivered review by purchase month for delivered orders?
SELECT month, AVG(review_score) AS value FROM fact_order WHERE order_status='delivered' GROUP BY month ORDER BY month;

-- 35. What is delivered merchandise value by purchase month for delivered orders?
SELECT month, SUM(gmv) AS value FROM fact_order WHERE order_status='delivered' GROUP BY month ORDER BY month;

-- 36. What is late delivery fraction by customer state for delivered orders?
SELECT customer_state, AVG(late) AS value FROM fact_order WHERE order_status='delivered' GROUP BY customer_state ORDER BY customer_state;

-- 37. What is mean delivery days by customer state for delivered orders?
SELECT customer_state, AVG(delivery_days) AS value FROM fact_order WHERE order_status='delivered' GROUP BY customer_state ORDER BY customer_state;

-- 38. What is delivered order count by customer state for delivered orders?
SELECT customer_state, COUNT(*) AS value FROM fact_order WHERE order_status='delivered' GROUP BY customer_state ORDER BY customer_state;

-- 39. What is mean delivered review by customer state for delivered orders?
SELECT customer_state, AVG(review_score) AS value FROM fact_order WHERE order_status='delivered' GROUP BY customer_state ORDER BY customer_state;

-- 40. What is delivered merchandise value by customer state for delivered orders?
SELECT customer_state, SUM(gmv) AS value FROM fact_order WHERE order_status='delivered' GROUP BY customer_state ORDER BY customer_state;

-- 41. What is merchandise value by category?
SELECT category, SUM(price) AS value FROM fact_item GROUP BY category ORDER BY value DESC;

-- 42. What is item count by category?
SELECT category, COUNT(*) AS value FROM fact_item GROUP BY category ORDER BY value DESC;

-- 43. What is orders by category?
SELECT category, COUNT(DISTINCT order_id) AS value FROM fact_item GROUP BY category ORDER BY value DESC;

-- 44. What is mean item price by category?
SELECT category, AVG(price) AS value FROM fact_item GROUP BY category ORDER BY value DESC;

-- 45. What is freight value by category?
SELECT category, SUM(freight_value) AS value FROM fact_item GROUP BY category ORDER BY value DESC;

-- 46. What is merchandise value by seller_id?
SELECT seller_id, SUM(price) AS value FROM fact_item GROUP BY seller_id ORDER BY value DESC;

-- 47. What is item count by seller_id?
SELECT seller_id, COUNT(*) AS value FROM fact_item GROUP BY seller_id ORDER BY value DESC;

-- 48. What is orders by seller_id?
SELECT seller_id, COUNT(DISTINCT order_id) AS value FROM fact_item GROUP BY seller_id ORDER BY value DESC;

-- 49. What is mean item price by seller_id?
SELECT seller_id, AVG(price) AS value FROM fact_item GROUP BY seller_id ORDER BY value DESC;

-- 50. What is freight value by seller_id?
SELECT seller_id, SUM(freight_value) AS value FROM fact_item GROUP BY seller_id ORDER BY value DESC;

-- 51. What is payment value by payment type?
SELECT payment_type, SUM(payment_value) AS value FROM fact_payment GROUP BY payment_type ORDER BY value DESC;

-- 52. What is payment records by payment type?
SELECT payment_type, COUNT(*) AS value FROM fact_payment GROUP BY payment_type ORDER BY value DESC;

-- 53. What is orders by payment type?
SELECT payment_type, COUNT(DISTINCT order_id) AS value FROM fact_payment GROUP BY payment_type ORDER BY value DESC;

-- 54. What is mean payment by payment type?
SELECT payment_type, AVG(payment_value) AS value FROM fact_payment GROUP BY payment_type ORDER BY value DESC;

-- 55. What is mean installments by payment type?
SELECT payment_type, AVG(payment_installments) AS value FROM fact_payment GROUP BY payment_type ORDER BY value DESC;