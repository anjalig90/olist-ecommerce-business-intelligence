# SQL dimensional model

## Entity relationship diagram

```mermaid
erDiagram
 DIM_CUSTOMER ||--o{ FACT_ORDER : customer_id
 DIM_MONTH ||--o{ FACT_ORDER : month
 DIM_PRODUCT ||--o{ FACT_ITEM : product_id
 DIM_SELLER ||--o{ FACT_ITEM : seller_id
 FACT_ORDER ||--o{ FACT_ITEM : logical_order_id
 FACT_ORDER ||--o{ FACT_PAYMENT : logical_order_id
 DIM_CUSTOMER {
 string customer_id PK
 string customer_unique_id
 string customer_city
 string customer_state
 int customer_zip_code_prefix
 }
 DIM_MONTH {
 string month PK
 }
 DIM_PRODUCT {
 string product_id PK
 string category
 }
 DIM_SELLER {
 string seller_id PK
 }
 FACT_ORDER {
 string order_id
 string customer_id
 string month
 float gmv
 float freight
 float payment_value
 float items
 float review_score
 float delivery_days
 float late
 }
 FACT_ITEM {
 string order_id
 int order_item_id
 string product_id
 string seller_id
 float price
 float freight_value
 }
 FACT_PAYMENT {
 string order_id
 int payment_sequential
 string payment_type
 int payment_installments
 float payment_value
 }
```

## Grain and keys

| Table | Grain | Logical key | Purpose |
|---|---|---|---|
| fact_order | One order | order_id | Executive, customer, delivery and financial KPIs |
| fact_item | One item line | order_id + order_item_id | Product and seller performance |
| fact_payment | One payment sequence | order_id + payment_sequential | Payment methods and installments |
| dim_customer | One customer record | customer_id | Location and repeat-buyer identifier |
| dim_month | One purchase month | month | Time grouping |
| dim_product | One product | product_id | English product category |
| dim_seller | One seller | seller_id | Seller grouping |

The diagram represents logical relationships, not declared SQL foreign-key constraints. The four dimension keys are enforced with unique indexes in src/warehouse.py, which also checks unmatched fact keys. Fact keys are logical identifiers; pandas to_sql does not create primary-key constraints. The seller dimension is ID-only and month dimension is not a full calendar. Customer_id is not a persistent buyer identity: use customer_unique_id for repeat purchasing.

## Preventing fanout
An order with two item rows and three payment rows produces six rows when both children are directly joined. Summing item prices or payments after that join overcounts. Instead aggregate each child independently:
```sql
WITH item_totals AS (
 SELECT order_id, SUM(price) AS gmv, SUM(freight_value) AS freight
 FROM fact_item GROUP BY order_id
), payment_totals AS (
 SELECT order_id, SUM(payment_value) AS paid
 FROM fact_payment GROUP BY order_id
)
SELECT o.order_id, i.gmv, i.freight, p.paid
FROM fact_order o
LEFT JOIN item_totals i ON o.order_id=i.order_id
LEFT JOIN payment_totals p ON o.order_id=p.order_id;
```
This illustrative query mirrors the Python aggregation design; it has not been separately executed in this documentation update. Left joins preserve orders lacking child records. Missing amounts remain NULL. Do not attribute order-level payments to individual products without an explicit allocation rule.

## Future production improvements
Add physical constraints, a daily calendar, seller attributes, shared conformed dimensions, incremental loading, lineage and freshness checks. These are proposed improvements, not implemented features.
