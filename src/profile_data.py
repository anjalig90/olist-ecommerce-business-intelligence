import zipfile, pandas as pd, json, sys
from pathlib import Path
archive=Path(sys.argv[1]) if len(sys.argv)>1 else Path('archive.zip')
with zipfile.ZipFile(archive) as z:
    tables={Path(n).stem:pd.read_csv(z.open(n)) for n in z.namelist() if n.endswith('.csv')}
profile={n:{'rows':len(d),'columns':len(d.columns),'duplicate_rows':int(d.duplicated().sum()),'missing_by_column':{c:int(v) for c,v in d.isna().sum().items()}} for n,d in tables.items()}
orders=tables['olist_orders_dataset']; items=tables['olist_order_items_dataset']; payments=tables['olist_order_payments_dataset']; customers=tables['olist_customers_dataset']
assert orders.order_id.is_unique
assert customers.customer_id.is_unique
assert not items.duplicated(['order_id','order_item_id']).any()
assert not payments.duplicated(['order_id','payment_sequential']).any()
metrics={'orders':len(orders),'unique_customers':int(customers.customer_unique_id.nunique()),'order_status_counts':orders.order_status.value_counts().to_dict(),'item_rows':len(items),'merchandise_value_brl_all_statuses':round(float(items.price.sum()),2),'freight_value_brl_all_statuses':round(float(items.freight_value.sum()),2),'recorded_payments_brl_all_statuses':round(float(payments.payment_value.sum()),2),'purchase_start':orders.order_purchase_timestamp.min(),'purchase_end':orders.order_purchase_timestamp.max()}
result={'profile':profile,'baseline':metrics}
Path('profile.json').write_text(json.dumps(result,indent=2))
print(json.dumps(metrics,indent=2))
