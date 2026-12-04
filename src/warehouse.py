import sqlite3
from pathlib import Path
root=Path(__file__).resolve().parents[1]
with sqlite3.connect(root/'analytics.sqlite') as c:
 c.executescript('''DROP TABLE IF EXISTS dim_customer; CREATE TABLE dim_customer AS SELECT DISTINCT customer_id,customer_unique_id,customer_city,customer_state,customer_zip_code_prefix FROM fact_order; CREATE UNIQUE INDEX customer_pk ON dim_customer(customer_id); DROP TABLE IF EXISTS dim_product; CREATE TABLE dim_product AS SELECT DISTINCT product_id,category FROM fact_item; CREATE UNIQUE INDEX product_pk ON dim_product(product_id); DROP TABLE IF EXISTS dim_month; CREATE TABLE dim_month AS SELECT DISTINCT month FROM fact_order; CREATE UNIQUE INDEX month_pk ON dim_month(month); DROP TABLE IF EXISTS dim_seller; CREATE TABLE dim_seller AS SELECT DISTINCT seller_id FROM fact_item; CREATE UNIQUE INDEX seller_pk ON dim_seller(seller_id);''')
 for table,key,dim in [('fact_order','customer_id','dim_customer'),('fact_order','month','dim_month'),('fact_item','product_id','dim_product'),('fact_item','seller_id','dim_seller')]:
  assert c.execute(f'SELECT COUNT(*) FROM {table} f LEFT JOIN {dim} d USING ({key}) WHERE d.{key} IS NULL').fetchone()[0]==0
 print('Four dimension uniqueness and referential integrity checks passed')
