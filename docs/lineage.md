# Data lineage
```mermaid
flowchart LR
 orders[orders CSV] --> orderfact[fact_order]
 customers[customers CSV] --> orderfact
 items[order_items CSV] --> agg[Order item aggregation]
 agg --> orderfact
 payments[order_payments CSV] --> payagg[Order payment aggregation]
 payagg --> orderfact
 reviews[order_reviews CSV] --> revagg[Mean review per order]
 revagg --> orderfact
 items --> itemfact[fact_item]
 products[products CSV] --> itemfact
 translation[category translation CSV] --> itemfact
 payments --> paymentfact[fact_payment]
 orderfact --> customer[dim_customer]
 orderfact --> month[dim_month]
 itemfact --> product[dim_product]
 itemfact --> seller[dim_seller]
 orderfact --> reports[SQL and Python reports]
 itemfact --> reports
 paymentfact --> reports
 reports --> dashboard[Streamlit]
 reports --> workbook[Excel]
```
The sellers and geolocation CSVs are loaded but not used in the current transformation. Seller IDs originate from order items. State comes from customer records, not geolocation coordinates. Reviews are averaged per order before joining. No payment allocation to individual products is implemented.
