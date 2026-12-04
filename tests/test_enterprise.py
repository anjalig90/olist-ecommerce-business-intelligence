import sqlite3, unittest
from src.enterprise import quality,rfm,benchmark
from fastapi.testclient import TestClient
from api.main import app
class Tests(unittest.TestCase):
    def test_analytics(self):
        with sqlite3.connect(':memory:') as db:
            db.executescript("""
            CREATE TABLE fact_order(order_id,customer_unique_id,order_purchase_timestamp,order_status,month,gmv,freight,payment_value);
            INSERT INTO fact_order VALUES ('a','x','2018-01-01','delivered','2018-01',10,2,12),('b','x','2018-02-01','delivered','2018-02',20,3,23),('c','y','2018-01-01','delivered','2018-01',30,4,34);
            CREATE TABLE fact_item(order_id,order_item_id,price,freight_value);
            INSERT INTO fact_item VALUES ('a',1,10,2),('b',1,20,3),('c',1,30,4);
            CREATE TABLE fact_payment(order_id,payment_sequential,payment_value);
            INSERT INTO fact_payment VALUES ('a',1,12),('b',1,23),('c',1,34);
            """)
            self.assertFalse(any(quality(db).values()))
            self.assertEqual(len(rfm(db)),2)
            self.assertEqual(rfm(db).frequency.sum(),3)
            self.assertEqual(benchmark(db)['before']['result'],benchmark(db)['after']['result'])
            db.execute("INSERT INTO fact_item VALUES ('a',1,10,2)")
            self.assertEqual(quality(db)['fact_item_duplicate_keys'],1)
    def test_api(self):
        c=TestClient(app)
        for path in ['/health','/metrics','/reports/monthly','/reports/categories','/reports/cohorts','/reports/states']:
            self.assertEqual(c.get(path).status_code,200)
        self.assertEqual(c.get('/reports/unknown').status_code,400)
        self.assertEqual(c.post('/assistant',json={'question':'monthly trends'}).status_code,200)
        self.assertEqual(c.post('/assistant',json={'question':'drop table'}).status_code,400)
