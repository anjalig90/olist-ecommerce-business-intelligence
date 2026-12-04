# Power BI implementation specification
Import fact_order, fact_item, fact_payment and dimensions from exported SQLite tables as CSV via Power Query. Use a daily calendar related to a date-only purchase field; customer dimension joins on customer_id, product and seller dimensions to item fact. Keep single-direction filters and avoid ambiguous fact-to-fact relationships. For order-level metrics by product, use explicit virtual relationships or a separate item-grain measure. Mark calendar as date table.
DAX measures:
```dax
Orders = DISTINCTCOUNT(fact_order[order_id])
GMV = SUM(fact_order[gmv])
Delivered Orders = CALCULATE([Orders], fact_order[order_status] = "delivered")
Late Rate = CALCULATE(AVERAGE(fact_order[late]), fact_order[order_status] = "delivered")
Item GMV = SUM(fact_item[price])
Recorded Payments = SUM(fact_payment[payment_value])
GMV Prior Month = CALCULATE([GMV], DATEADD('Calendar'[Date], -1, MONTH))
GMV MoM % = DIVIDE([GMV] - [GMV Prior Month], [GMV Prior Month])
```
Pages: executive (KPI cards, monthly line), customer (segment bar, cohort matrix), products (Pareto and basket), seller (volume/late scatter), operations (journey and state), finance (payments and reconciliation), quality (missing and negative durations). Add date slicer only where relationships support it, drillthrough on seller, tooltip definitions and conditional formatting. Verify unfiltered totals 99,441 orders, R$13,591,643.70 GMV, 96,478 delivered and 8.11% late. Verify product filters do not silently alter unrelated order measures. Native PBIX and DAX execution require Power BI Desktop on Windows; this is a specification, not a validated report.
