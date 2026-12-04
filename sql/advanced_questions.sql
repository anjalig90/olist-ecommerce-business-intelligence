-- 56. What is cancellation fraction by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(order_status='canceled') AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 57. What is unavailable fraction by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(order_status='unavailable') AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 58. What is delivery completion fraction by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(order_status='delivered') AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 59. What is mean freight charge by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(freight) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 60. What is mean recorded payment by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(payment_value) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 61. What is freight to merchandise ratio by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, SUM(freight)/NULLIF(SUM(gmv),0) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 62. What is mean basket units by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(items) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 63. What is share with low reviews by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score<=2 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 64. What is share with high reviews by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score>=4 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 65. What is review coverage by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(review_score IS NOT NULL) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 66. What is late fraction among delivered by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(CASE WHEN order_status='delivered' THEN late END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 67. What is mean delivered transit days by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(CASE WHEN order_status='delivered' THEN delivery_days END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 68. What is share delivered within seven days by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days<=7 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 69. What is share delivered after 30 days by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days>30 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 70. What is mean approval hours by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG((julianday(order_approved_at)-julianday(order_purchase_timestamp))*24) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 71. What is mean carrier handoff days by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(julianday(order_delivered_carrier_date)-julianday(order_approved_at)) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 72. What is mean carrier transit days by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(julianday(order_delivered_customer_date)-julianday(order_delivered_carrier_date)) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 73. What is share with payment discrepancy above one BRL by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(CASE WHEN payment_value IS NOT NULL AND gmv IS NOT NULL THEN ABS(payment_value-gmv-freight)>1 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 74. What is mean payment discrepancy by purchase weekday?
SELECT strftime('%w',order_purchase_timestamp) AS segment, AVG(payment_value-gmv-freight) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 75. What is cancellation fraction by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(order_status='canceled') AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 76. What is unavailable fraction by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(order_status='unavailable') AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 77. What is delivery completion fraction by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(order_status='delivered') AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 78. What is mean freight charge by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(freight) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 79. What is mean recorded payment by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(payment_value) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 80. What is freight to merchandise ratio by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, SUM(freight)/NULLIF(SUM(gmv),0) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 81. What is mean basket units by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(items) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 82. What is share with low reviews by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score<=2 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 83. What is share with high reviews by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score>=4 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 84. What is review coverage by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(review_score IS NOT NULL) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 85. What is late fraction among delivered by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(CASE WHEN order_status='delivered' THEN late END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 86. What is mean delivered transit days by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(CASE WHEN order_status='delivered' THEN delivery_days END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 87. What is share delivered within seven days by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days<=7 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 88. What is share delivered after 30 days by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days>30 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 89. What is mean approval hours by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG((julianday(order_approved_at)-julianday(order_purchase_timestamp))*24) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 90. What is mean carrier handoff days by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(julianday(order_delivered_carrier_date)-julianday(order_approved_at)) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 91. What is mean carrier transit days by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(julianday(order_delivered_customer_date)-julianday(order_delivered_carrier_date)) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 92. What is share with payment discrepancy above one BRL by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(CASE WHEN payment_value IS NOT NULL AND gmv IS NOT NULL THEN ABS(payment_value-gmv-freight)>1 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 93. What is mean payment discrepancy by purchase hour?
SELECT strftime('%H',order_purchase_timestamp) AS segment, AVG(payment_value-gmv-freight) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 94. What is cancellation fraction by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(order_status='canceled') AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 95. What is unavailable fraction by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(order_status='unavailable') AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 96. What is delivery completion fraction by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(order_status='delivered') AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 97. What is mean freight charge by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(freight) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 98. What is mean recorded payment by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(payment_value) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 99. What is freight to merchandise ratio by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, SUM(freight)/NULLIF(SUM(gmv),0) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 100. What is mean basket units by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(items) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 101. What is share with low reviews by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score<=2 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 102. What is share with high reviews by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score>=4 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 103. What is review coverage by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(review_score IS NOT NULL) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 104. What is late fraction among delivered by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(CASE WHEN order_status='delivered' THEN late END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 105. What is mean delivered transit days by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(CASE WHEN order_status='delivered' THEN delivery_days END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 106. What is share delivered within seven days by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days<=7 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 107. What is share delivered after 30 days by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days>30 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 108. What is mean approval hours by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG((julianday(order_approved_at)-julianday(order_purchase_timestamp))*24) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 109. What is mean carrier handoff days by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(julianday(order_delivered_carrier_date)-julianday(order_approved_at)) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 110. What is mean carrier transit days by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(julianday(order_delivered_customer_date)-julianday(order_delivered_carrier_date)) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 111. What is share with payment discrepancy above one BRL by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(CASE WHEN payment_value IS NOT NULL AND gmv IS NOT NULL THEN ABS(payment_value-gmv-freight)>1 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 112. What is mean payment discrepancy by basket size?
SELECT CASE WHEN items IS NULL THEN 'missing' WHEN items=1 THEN 'single' WHEN items<=3 THEN '2-3' ELSE '4+' END AS segment, AVG(payment_value-gmv-freight) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 113. What is cancellation fraction by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(order_status='canceled') AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 114. What is unavailable fraction by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(order_status='unavailable') AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 115. What is delivery completion fraction by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(order_status='delivered') AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 116. What is mean freight charge by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(freight) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 117. What is mean recorded payment by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(payment_value) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 118. What is freight to merchandise ratio by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, SUM(freight)/NULLIF(SUM(gmv),0) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 119. What is mean basket units by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(items) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 120. What is share with low reviews by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score<=2 END) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 121. What is share with high reviews by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score>=4 END) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 122. What is review coverage by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(review_score IS NOT NULL) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 123. What is late fraction among delivered by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(CASE WHEN order_status='delivered' THEN late END) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 124. What is mean delivered transit days by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(CASE WHEN order_status='delivered' THEN delivery_days END) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 125. What is share delivered within seven days by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days<=7 END) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 126. What is share delivered after 30 days by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days>30 END) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 127. What is mean approval hours by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG((julianday(order_approved_at)-julianday(order_purchase_timestamp))*24) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 128. What is mean carrier handoff days by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(julianday(order_delivered_carrier_date)-julianday(order_approved_at)) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 129. What is mean carrier transit days by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(julianday(order_delivered_customer_date)-julianday(order_delivered_carrier_date)) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 130. What is share with payment discrepancy above one BRL by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(CASE WHEN payment_value IS NOT NULL AND gmv IS NOT NULL THEN ABS(payment_value-gmv-freight)>1 END) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 131. What is mean payment discrepancy by customer purchase frequency?
SELECT CASE WHEN frequency=1 THEN 'single' WHEN frequency=2 THEN 'two' ELSE '3+' END AS segment, AVG(payment_value-gmv-freight) AS value FROM (SELECT f.*, COUNT(*) OVER(PARTITION BY customer_unique_id) frequency FROM fact_order f) GROUP BY 1 ORDER BY 1;

-- 132. What is cancellation fraction by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(order_status='canceled') AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 133. What is unavailable fraction by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(order_status='unavailable') AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 134. What is delivery completion fraction by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(order_status='delivered') AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 135. What is mean freight charge by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(freight) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 136. What is mean recorded payment by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(payment_value) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 137. What is freight to merchandise ratio by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, SUM(freight)/NULLIF(SUM(gmv),0) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 138. What is mean basket units by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(items) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 139. What is share with low reviews by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score<=2 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 140. What is share with high reviews by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(CASE WHEN review_score IS NOT NULL THEN review_score>=4 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 141. What is review coverage by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(review_score IS NOT NULL) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 142. What is late fraction among delivered by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(CASE WHEN order_status='delivered' THEN late END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 143. What is mean delivered transit days by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(CASE WHEN order_status='delivered' THEN delivery_days END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 144. What is share delivered within seven days by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days<=7 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 145. What is share delivered after 30 days by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(CASE WHEN order_status='delivered' AND delivery_days IS NOT NULL THEN delivery_days>30 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 146. What is mean approval hours by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG((julianday(order_approved_at)-julianday(order_purchase_timestamp))*24) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 147. What is mean carrier handoff days by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(julianday(order_delivered_carrier_date)-julianday(order_approved_at)) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 148. What is mean carrier transit days by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(julianday(order_delivered_customer_date)-julianday(order_delivered_carrier_date)) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 149. What is share with payment discrepancy above one BRL by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(CASE WHEN payment_value IS NOT NULL AND gmv IS NOT NULL THEN ABS(payment_value-gmv-freight)>1 END) AS value FROM fact_order GROUP BY 1 ORDER BY 1;

-- 150. What is mean payment discrepancy by merchandise value band?
SELECT CASE WHEN gmv IS NULL THEN 'missing' WHEN gmv<50 THEN '<50' WHEN gmv<150 THEN '50-149' WHEN gmv<500 THEN '150-499' ELSE '500+' END AS segment, AVG(payment_value-gmv-freight) AS value FROM fact_order GROUP BY 1 ORDER BY 1;