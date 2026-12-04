# Data dictionary: analytical fields
| Table | Field | Meaning |
|---|---|---|
| fact_order | order_id | Order identifier |
| fact_order | customer_id | Order-linked customer record |
| fact_order | customer_unique_id | Persistent buyer identifier |
| fact_order | customer_city | Customer city |
| fact_order | customer_state | Customer state |
| fact_order | customer_zip_code_prefix | Postal prefix |
| fact_order | order_status | Recorded order lifecycle status |
| fact_order | order_purchase_timestamp | Purchase timestamp |
| fact_order | order_approved_at | Approval timestamp |
| fact_order | order_delivered_carrier_date | Carrier handoff timestamp |
| fact_order | order_delivered_customer_date | Actual delivery timestamp |
| fact_order | order_estimated_delivery_date | Estimated delivery timestamp |
| fact_order | month | Purchase calendar month |
| fact_order | gmv | Sum of item prices in BRL |
| fact_order | freight | Sum of item freight in BRL |
| fact_order | items | Number of item rows |
| fact_order | payment_value | Sum of recorded payments in BRL |
| fact_order | review_score | Mean review score per order |
| fact_order | delivery_days | Elapsed purchase to delivery days |
| fact_order | late | 1 when actual delivery exceeds estimate, 0 otherwise, null when dates missing |
| fact_item | order_id | Parent order identifier |
| fact_item | order_item_id | Item sequence |
| fact_item | product_id | Product identifier |
| fact_item | seller_id | Seller identifier |
| fact_item | shipping_limit_date | Seller shipping deadline |
| fact_item | price | Item price in BRL |
| fact_item | freight_value | Item freight in BRL |
| fact_item | product_category_name | Source category |
| fact_item | product_category_name_english | Translated category |
| fact_item | category | English category or Unknown |
| fact_item | product_name_lenght | Product name length (source spelling) |
| fact_item | product_description_lenght | Description length (source spelling) |
| fact_item | product_photos_qty | Photo count |
| fact_item | product_weight_g | Weight in grams |
| fact_item | product_length_cm | Length in cm |
| fact_item | product_height_cm | Height in cm |
| fact_item | product_width_cm | Width in cm |
| fact_payment | order_id | Parent order identifier |
| fact_payment | payment_sequential | Payment sequence |
| fact_payment | payment_type | Payment method |
| fact_payment | payment_installments | Installment count |
| fact_payment | payment_value | Recorded payment BRL |
| dim_customer | customer_id | Unique dimension key |
| dim_customer | customer_unique_id | Buyer identifier |
| dim_customer | customer_city | City |
| dim_customer | customer_state | State |
| dim_customer | customer_zip_code_prefix | Postal prefix |
| dim_month | month | Unique purchase month |
| dim_product | product_id | Unique product key |
| dim_product | category | English category |
| dim_seller | seller_id | Unique seller key |

Identifiers are strings; amounts and elapsed days numeric; timestamps are parsed by pandas. Null denotes missing evidence. SQLite physical types are inferred by pandas. This dictionary covers analytical fields; it is not a verified full source CSV schema.
