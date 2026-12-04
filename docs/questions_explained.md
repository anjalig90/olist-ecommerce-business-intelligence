# All 150 business questions

Each entry identifies the exact published question and calculation. Monetary measures are BRL; fractions range from zero to one. Grouped results are descriptive, not causal. See the linked SQL files for complete queries and reports for executed answers.

### 1. What is order count by purchase month?

Counts rows at the selected fact grain. Order grain; use the explicit status and eligibility filters.

```sql
SELECT month, COUNT(*) AS value FROM fact_order GROUP BY month ORDER BY month;
```

### 2. What is unique customers by purchase month?

Counts distinct identifiers, not rows; distinct counts across groups are not additive. Order grain; use the explicit status and eligibility filters.

```sql
SELECT month, COUNT(DISTINCT customer_unique_id) AS value FROM fact_order GROUP BY month ORDER BY month;
```

### 3. What is merchandise value by purchase month?

Adds recorded values at the selected grain; missing values are excluded. Order grain; use the explicit status and eligibility filters.

```sql
SELECT month, SUM(gmv) AS value FROM fact_order GROUP BY month ORDER BY month;
```

### 4. What is freight value by purchase month?

Adds recorded values at the selected grain; missing values are excluded. Order grain; use the explicit status and eligibility filters.

```sql
SELECT month, SUM(freight) AS value FROM fact_order GROUP BY month ORDER BY month;
```

### 5. What is recorded payments by purchase month?

Adds recorded values at the selected grain; missing values are excluded. Order grain; use the explicit status and eligibility filters.

```sql
SELECT month, SUM(payment_value) AS value FROM fact_order GROUP BY month ORDER BY month;
```

### 6. What is mean merchandise value per order with items by purchase month?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT month, AVG(gmv) AS value FROM fact_order GROUP BY month ORDER BY month;
```

### 7. What is mean order review by purchase month?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT month, AVG(review_score) AS value FROM fact_order GROUP BY month ORDER BY month;
```

### 8. What is item count by purchase month?

Adds recorded values at the selected grain; missing values are excluded. Order grain; use the explicit status and eligibility filters.

```sql
SELECT month, SUM(items) AS value FROM fact_order GROUP BY month ORDER BY month;
```

### 9. What is orders missing items by purchase month?

Counts records meeting the specified exception condition. Order grain; use the explicit status and eligibility filters.

```sql
SELECT month, SUM(CASE WHEN gmv IS NULL THEN 1 ELSE 0 END) AS value FROM fact_order GROUP BY month ORDER BY month;
```

### 10. What is orders missing payments by purchase month?

Counts records meeting the specified exception condition. Order grain; use the explicit status and eligibility filters.

```sql
SELECT month, SUM(CASE WHEN payment_value IS NULL THEN 1 ELSE 0 END) AS value FROM fact_order GROUP BY month ORDER BY month;
```

### 11. What is order count by customer state?

Counts rows at the selected fact grain. Order grain; use the explicit status and eligibility filters.

```sql
SELECT customer_state, COUNT(*) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;
```

### 12. What is unique customers by customer state?

Counts distinct identifiers, not rows; distinct counts across groups are not additive. Order grain; use the explicit status and eligibility filters.

```sql
SELECT customer_state, COUNT(DISTINCT customer_unique_id) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;
```

### 13. What is merchandise value by customer state?

Adds recorded values at the selected grain; missing values are excluded. Order grain; use the explicit status and eligibility filters.

```sql
SELECT customer_state, SUM(gmv) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;
```

### 14. What is freight value by customer state?

Adds recorded values at the selected grain; missing values are excluded. Order grain; use the explicit status and eligibility filters.

```sql
SELECT customer_state, SUM(freight) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;
```

### 15. What is recorded payments by customer state?

Adds recorded values at the selected grain; missing values are excluded. Order grain; use the explicit status and eligibility filters.

```sql
SELECT customer_state, SUM(payment_value) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;
```

### 16. What is mean merchandise value per order with items by customer state?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT customer_state, AVG(gmv) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;
```

### 17. What is mean order review by customer state?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT customer_state, AVG(review_score) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;
```

### 18. What is item count by customer state?

Adds recorded values at the selected grain; missing values are excluded. Order grain; use the explicit status and eligibility filters.

```sql
SELECT customer_state, SUM(items) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;
```

### 19. What is orders missing items by customer state?

Counts records meeting the specified exception condition. Order grain; use the explicit status and eligibility filters.

```sql
SELECT customer_state, SUM(CASE WHEN gmv IS NULL THEN 1 ELSE 0 END) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;
```

### 20. What is orders missing payments by customer state?

Counts records meeting the specified exception condition. Order grain; use the explicit status and eligibility filters.

```sql
SELECT customer_state, SUM(CASE WHEN payment_value IS NULL THEN 1 ELSE 0 END) AS value FROM fact_order GROUP BY customer_state ORDER BY customer_state;
```

### 21. What is order count by order status?

Counts rows at the selected fact grain. Order grain; use the explicit status and eligibility filters.

```sql
SELECT order_status, COUNT(*) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;
```

### 22. What is unique customers by order status?

Counts distinct identifiers, not rows; distinct counts across groups are not additive. Order grain; use the explicit status and eligibility filters.

```sql
SELECT order_status, COUNT(DISTINCT customer_unique_id) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;
```

### 23. What is merchandise value by order status?

Adds recorded values at the selected grain; missing values are excluded. Order grain; use the explicit status and eligibility filters.

```sql
SELECT order_status, SUM(gmv) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;
```

### 24. What is freight value by order status?

Adds recorded values at the selected grain; missing values are excluded. Order grain; use the explicit status and eligibility filters.

```sql
SELECT order_status, SUM(freight) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;
```

### 25. What is recorded payments by order status?

Adds recorded values at the selected grain; missing values are excluded. Order grain; use the explicit status and eligibility filters.

```sql
SELECT order_status, SUM(payment_value) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;
```

### 26. What is mean merchandise value per order with items by order status?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT order_status, AVG(gmv) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;
```

### 27. What is mean order review by order status?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT order_status, AVG(review_score) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;
```

### 28. What is item count by order status?

Adds recorded values at the selected grain; missing values are excluded. Order grain; use the explicit status and eligibility filters.

```sql
SELECT order_status, SUM(items) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;
```

### 29. What is orders missing items by order status?

Counts records meeting the specified exception condition. Order grain; use the explicit status and eligibility filters.

```sql
SELECT order_status, SUM(CASE WHEN gmv IS NULL THEN 1 ELSE 0 END) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;
```

### 30. What is orders missing payments by order status?

Counts records meeting the specified exception condition. Order grain; use the explicit status and eligibility filters.

```sql
SELECT order_status, SUM(CASE WHEN payment_value IS NULL THEN 1 ELSE 0 END) AS value FROM fact_order GROUP BY order_status ORDER BY order_status;
```

### 31. What is late delivery fraction by purchase month for delivered orders?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT month, AVG(late) AS value FROM fact_order WHERE order_status='delivered' GROUP BY month ORDER BY month;
```

### 32. What is mean delivery days by purchase month for delivered orders?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT month, AVG(delivery_days) AS value FROM fact_order WHERE order_status='delivered' GROUP BY month ORDER BY month;
```

### 33. What is delivered order count by purchase month for delivered orders?

Counts rows at the selected fact grain. Order grain; use the explicit status and eligibility filters.

```sql
SELECT month, COUNT(*) AS value FROM fact_order WHERE order_status='delivered' GROUP BY month ORDER BY month;
```

### 34. What is mean delivered review by purchase month for delivered orders?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT month, AVG(review_score) AS value FROM fact_order WHERE order_status='delivered' GROUP BY month ORDER BY month;
```

### 35. What is delivered merchandise value by purchase month for delivered orders?

Adds recorded values at the selected grain; missing values are excluded. Order grain; use the explicit status and eligibility filters.

```sql
SELECT month, SUM(gmv) AS value FROM fact_order WHERE order_status='delivered' GROUP BY month ORDER BY month;
```

### 36. What is late delivery fraction by customer state for delivered orders?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT customer_state, AVG(late) AS value FROM fact_order WHERE order_status='delivered' GROUP BY customer_state ORDER BY customer_state;
```

### 37. What is mean delivery days by customer state for delivered orders?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT customer_state, AVG(delivery_days) AS value FROM fact_order WHERE order_status='delivered' GROUP BY customer_state ORDER BY customer_state;
```

### 38. What is delivered order count by customer state for delivered orders?

Counts rows at the selected fact grain. Order grain; use the explicit status and eligibility filters.

```sql
SELECT customer_state, COUNT(*) AS value FROM fact_order WHERE order_status='delivered' GROUP BY customer_state ORDER BY customer_state;
```

### 39. What is mean delivered review by customer state for delivered orders?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT customer_state, AVG(review_score) AS value FROM fact_order WHERE order_status='delivered' GROUP BY customer_state ORDER BY customer_state;
```

### 40. What is delivered merchandise value by customer state for delivered orders?

Adds recorded values at the selected grain; missing values are excluded. Order grain; use the explicit status and eligibility filters.

```sql
SELECT customer_state, SUM(gmv) AS value FROM fact_order WHERE order_status='delivered' GROUP BY customer_state ORDER BY customer_state;
```

### 41. What is merchandise value by category?

Adds recorded values at the selected grain; missing values are excluded. Item-line grain; order counts can overlap across groups.

```sql
SELECT category, SUM(price) AS value FROM fact_item GROUP BY category ORDER BY value DESC;
```

### 42. What is item count by category?

Counts rows at the selected fact grain. Item-line grain; order counts can overlap across groups.

```sql
SELECT category, COUNT(*) AS value FROM fact_item GROUP BY category ORDER BY value DESC;
```

### 43. What is orders by category?

Counts distinct identifiers, not rows; distinct counts across groups are not additive. Item-line grain; order counts can overlap across groups.

```sql
SELECT category, COUNT(DISTINCT order_id) AS value FROM fact_item GROUP BY category ORDER BY value DESC;
```

### 44. What is mean item price by category?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Item-line grain; order counts can overlap across groups.

```sql
SELECT category, AVG(price) AS value FROM fact_item GROUP BY category ORDER BY value DESC;
```

### 45. What is freight value by category?

Adds recorded values at the selected grain; missing values are excluded. Item-line grain; order counts can overlap across groups.

```sql
SELECT category, SUM(freight_value) AS value FROM fact_item GROUP BY category ORDER BY value DESC;
```

### 46. What is merchandise value by seller_id?

Adds recorded values at the selected grain; missing values are excluded. Item-line grain; order counts can overlap across groups.

```sql
SELECT seller_id, SUM(price) AS value FROM fact_item GROUP BY seller_id ORDER BY value DESC;
```

### 47. What is item count by seller_id?

Counts rows at the selected fact grain. Item-line grain; order counts can overlap across groups.

```sql
SELECT seller_id, COUNT(*) AS value FROM fact_item GROUP BY seller_id ORDER BY value DESC;
```

### 48. What is orders by seller_id?

Counts distinct identifiers, not rows; distinct counts across groups are not additive. Item-line grain; order counts can overlap across groups.

```sql
SELECT seller_id, COUNT(DISTINCT order_id) AS value FROM fact_item GROUP BY seller_id ORDER BY value DESC;
```

### 49. What is mean item price by seller_id?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Item-line grain; order counts can overlap across groups.

```sql
SELECT seller_id, AVG(price) AS value FROM fact_item GROUP BY seller_id ORDER BY value DESC;
```

### 50. What is freight value by seller_id?

Adds recorded values at the selected grain; missing values are excluded. Item-line grain; order counts can overlap across groups.

```sql
SELECT seller_id, SUM(freight_value) AS value FROM fact_item GROUP BY seller_id ORDER BY value DESC;
```

### 51. What is payment value by payment type?

Adds recorded values at the selected grain; missing values are excluded. Payment-sequence grain; one order can use multiple methods.

```sql
SELECT payment_type, SUM(payment_value) AS value FROM fact_payment GROUP BY payment_type ORDER BY value DESC;
```

### 52. What is payment records by payment type?

Counts rows at the selected fact grain. Payment-sequence grain; one order can use multiple methods.

```sql
SELECT payment_type, COUNT(*) AS value FROM fact_payment GROUP BY payment_type ORDER BY value DESC;
```

### 53. What is orders by payment type?

Counts distinct identifiers, not rows; distinct counts across groups are not additive. Payment-sequence grain; one order can use multiple methods.

```sql
SELECT payment_type, COUNT(DISTINCT order_id) AS value FROM fact_payment GROUP BY payment_type ORDER BY value DESC;
```

### 54. What is mean payment by payment type?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Payment-sequence grain; one order can use multiple methods.

```sql
SELECT payment_type, AVG(payment_value) AS value FROM fact_payment GROUP BY payment_type ORDER BY value DESC;
```

### 55. What is mean installments by payment type?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Payment-sequence grain; one order can use multiple methods.

```sql
SELECT payment_type, AVG(payment_installments) AS value FROM fact_payment GROUP BY payment_type ORDER BY value DESC;
```

### 56. What is cancellation fraction by purchase weekday?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(order_status='canceled') AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 57. What is unavailable fraction by purchase weekday?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(order_status='unavailable') AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 58. What is delivery completion fraction by purchase weekday?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(order_status='delivered') AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 59. What is mean freight charge by purchase weekday?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(freight) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 60. What is mean recorded payment by purchase weekday?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(payment_value) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 61. What is freight to merchandise ratio by purchase weekday?

Uses a ratio of totals; a zero denominator produces NULL. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, SUM(freight)/NULLIF(SUM(gmv),0) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 62. What is mean basket units by purchase weekday?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(items) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 63. What is share with low reviews by purchase weekday?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score<=2 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 64. What is share with high reviews by purchase weekday?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score>=4 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 65. What is review coverage by purchase weekday?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(review_score IS NOT NULL) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 66. What is late fraction among delivered by purchase weekday?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(CASE WHEN order_status='delivered' THEN late END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 67. What is mean delivered transit days by purchase weekday?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(CASE WHEN order_status='delivered' THEN delivery_days END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 68. What is share delivered within seven days by purchase weekday?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days<=7 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 69. What is share delivered after 30 days by purchase weekday?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days>30 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 70. What is mean approval hours by purchase weekday?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG((julianday(order_approved_at)-julianday(order_purchase_timestamp))*24) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 71. What is mean carrier handoff days by purchase weekday?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(julianday(order_delivered_carrier_date)-julianday(order_approved_at)) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 72. What is mean carrier transit days by purchase weekday?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(julianday(order_delivered_customer_date)-julianday(order_delivered_carrier_date)) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 73. What is share with payment discrepancy above one BRL by purchase weekday?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(CASE WHEN payment_value IS NOT NULL AND gmv IS NOT NULL THEN ABS(payment_value-gmv-freight)>1 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 74. What is mean payment discrepancy by purchase weekday?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(payment_value-gmv-freight) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 75. What is cancellation fraction by purchase hour?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(order_status='canceled') AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 76. What is unavailable fraction by purchase hour?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(order_status='unavailable') AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 77. What is delivery completion fraction by purchase hour?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(order_status='delivered') AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 78. What is mean freight charge by purchase hour?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(freight) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 79. What is mean recorded payment by purchase hour?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(payment_value) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 80. What is freight to merchandise ratio by purchase hour?

Uses a ratio of totals; a zero denominator produces NULL. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, SUM(freight)/NULLIF(SUM(gmv),0) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 81. What is mean basket units by purchase hour?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(items) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 82. What is share with low reviews by purchase hour?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score<=2 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 83. What is share with high reviews by purchase hour?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score>=4 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 84. What is review coverage by purchase hour?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(review_score IS NOT NULL) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 85. What is late fraction among delivered by purchase hour?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(CASE WHEN order_status='delivered' THEN late END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 86. What is mean delivered transit days by purchase hour?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(CASE WHEN order_status='delivered' THEN delivery_days END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 87. What is share delivered within seven days by purchase hour?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days<=7 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 88. What is share delivered after 30 days by purchase hour?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days>30 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 89. What is mean approval hours by purchase hour?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG((julianday(order_approved_at)-julianday(order_purchase_timestamp))*24) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 90. What is mean carrier handoff days by purchase hour?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(julianday(order_delivered_carrier_date)-julianday(order_approved_at)) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 91. What is mean carrier transit days by purchase hour?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(julianday(order_delivered_customer_date)-julianday(order_delivered_carrier_date)) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 92. What is share with payment discrepancy above one BRL by purchase hour?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(CASE WHEN payment_value IS NOT NULL AND gmv IS NOT NULL THEN ABS(payment_value-gmv-freight)>1 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 93. What is mean payment discrepancy by purchase hour?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(payment_value-gmv-freight) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 94. What is cancellation fraction by basket size?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(order_status='canceled') AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 95. What is unavailable fraction by basket size?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(order_status='unavailable') AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 96. What is delivery completion fraction by basket size?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(order_status='delivered') AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 97. What is mean freight charge by basket size?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(freight) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 98. What is mean recorded payment by basket size?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(payment_value) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 99. What is freight to merchandise ratio by basket size?

Uses a ratio of totals; a zero denominator produces NULL. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, SUM(freight)/NULLIF(SUM(gmv),0) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 100. What is mean basket units by basket size?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(items) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 101. What is share with low reviews by basket size?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score<=2 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 102. What is share with high reviews by basket size?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score>=4 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 103. What is review coverage by basket size?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(review_score IS NOT NULL) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 104. What is late fraction among delivered by basket size?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(CASE WHEN order_status='delivered' THEN late END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 105. What is mean delivered transit days by basket size?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(CASE WHEN order_status='delivered' THEN delivery_days END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 106. What is share delivered within seven days by basket size?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days<=7 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 107. What is share delivered after 30 days by basket size?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days>30 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 108. What is mean approval hours by basket size?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG((julianday(order_approved_at)-julianday(order_purchase_timestamp))*24) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 109. What is mean carrier handoff days by basket size?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(julianday(order_delivered_carrier_date)-julianday(order_approved_at)) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 110. What is mean carrier transit days by basket size?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(julianday(order_delivered_customer_date)-julianday(order_delivered_carrier_date)) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 111. What is share with payment discrepancy above one BRL by basket size?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(CASE WHEN payment_value IS NOT NULL AND gmv IS NOT NULL THEN ABS(payment_value-gmv-freight)>1 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 112. What is mean payment discrepancy by basket size?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(payment_value-gmv-freight) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 113. What is cancellation fraction by customer purchase frequency?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(order_status='canceled') AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 114. What is unavailable fraction by customer purchase frequency?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(order_status='unavailable') AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 115. What is delivery completion fraction by customer purchase frequency?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(order_status='delivered') AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 116. What is mean freight charge by customer purchase frequency?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(freight) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 117. What is mean recorded payment by customer purchase frequency?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(payment_value) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 118. What is freight to merchandise ratio by customer purchase frequency?

Uses a ratio of totals; a zero denominator produces NULL. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, SUM(freight)/NULLIF(SUM(gmv),0) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 119. What is mean basket units by customer purchase frequency?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(items) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 120. What is share with low reviews by customer purchase frequency?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score<=2 END) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 121. What is share with high reviews by customer purchase frequency?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score>=4 END) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 122. What is review coverage by customer purchase frequency?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(review_score IS NOT NULL) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 123. What is late fraction among delivered by customer purchase frequency?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(CASE WHEN order_status='delivered' THEN late END) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 124. What is mean delivered transit days by customer purchase frequency?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(CASE WHEN order_status='delivered' THEN delivery_days END) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 125. What is share delivered within seven days by customer purchase frequency?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days<=7 END) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 126. What is share delivered after 30 days by customer purchase frequency?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days>30 END) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 127. What is mean approval hours by customer purchase frequency?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG((julianday(order_approved_at)-julianday(order_purchase_timestamp))*24) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 128. What is mean carrier handoff days by customer purchase frequency?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(julianday(order_delivered_carrier_date)-julianday(order_approved_at)) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 129. What is mean carrier transit days by customer purchase frequency?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(julianday(order_delivered_customer_date)-julianday(order_delivered_carrier_date)) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 130. What is share with payment discrepancy above one BRL by customer purchase frequency?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(CASE WHEN payment_value IS NOT NULL AND gmv IS NOT NULL THEN ABS(payment_value-gmv-freight)>1 END) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 131. What is mean payment discrepancy by customer purchase frequency?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(payment_value-gmv-freight) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;
```

### 132. What is cancellation fraction by merchandise value band?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(order_status='canceled') AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 133. What is unavailable fraction by merchandise value band?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(order_status='unavailable') AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 134. What is delivery completion fraction by merchandise value band?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(order_status='delivered') AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 135. What is mean freight charge by merchandise value band?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(freight) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 136. What is mean recorded payment by merchandise value band?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(payment_value) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 137. What is freight to merchandise ratio by merchandise value band?

Uses a ratio of totals; a zero denominator produces NULL. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, SUM(freight)/NULLIF(SUM(gmv),0) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 138. What is mean basket units by merchandise value band?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(items) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 139. What is share with low reviews by merchandise value band?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score<=2 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 140. What is share with high reviews by merchandise value band?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score>=4 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 141. What is review coverage by merchandise value band?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(review_score IS NOT NULL) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 142. What is late fraction among delivered by merchandise value band?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(CASE WHEN order_status='delivered' THEN late END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 143. What is mean delivered transit days by merchandise value band?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(CASE WHEN order_status='delivered' THEN delivery_days END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 144. What is share delivered within seven days by merchandise value band?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days<=7 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 145. What is share delivered after 30 days by merchandise value band?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days>30 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 146. What is mean approval hours by merchandise value band?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG((julianday(order_approved_at)-julianday(order_purchase_timestamp))*24) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 147. What is mean carrier handoff days by merchandise value band?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(julianday(order_delivered_carrier_date)-julianday(order_approved_at)) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 148. What is mean carrier transit days by merchandise value band?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(julianday(order_delivered_customer_date)-julianday(order_delivered_carrier_date)) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 149. What is share with payment discrepancy above one BRL by merchandise value band?

Averages only eligible non-null observations; boolean indicators yield fractions. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(CASE WHEN payment_value IS NOT NULL AND gmv IS NOT NULL THEN ABS(payment_value-gmv-freight)>1 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```

### 150. What is mean payment discrepancy by merchandise value band?

Computes an arithmetic mean over non-null values; inspect group size before comparison. Order grain; use the explicit status and eligibility filters.

```sql
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(payment_value-gmv-freight) AS value FROM fact_order GROUP BY 1 ORDER BY 1;
```
