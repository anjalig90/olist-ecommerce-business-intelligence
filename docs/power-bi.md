# Power BI implementation
Import fact_order and dimensions from exported CSVs or SQLite via an appropriate driver. Relate dim_customer[customer_id] and dim_month[month] one-to-many to fact_order, single direction. Use separate item and payment pages unless shared dimensions are implemented. Measures:
- Orders = COUNTROWS(fact_order)
- GMV = SUM(fact_order[gmv])
- Payments = SUM(fact_order[payment_value])
- Late Rate = CALCULATE(AVERAGE(fact_order[late]), fact_order[order_status] = "delivered")
Use month on trend charts, state on geographic bar charts and review score by late flag. Validate against metrics.json. Native PBIX and DAX execution not tested here.