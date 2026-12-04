from pathlib import Path
import json,csv
from fastapi import FastAPI,HTTPException
from pydantic import BaseModel
ROOT=Path(__file__).resolve().parents[1]/'reports'
app=FastAPI(title='Olist Analytics API')
REPORTS={'monthly':'monthly.csv','categories':'technique_2.csv','cohorts':'technique_4.csv','states':'states.csv','rfm':'rfm_summary.csv'}
@app.get('/health')
def health(): return {'status':'ok'}
@app.get('/metrics')
def metrics(): return json.loads((ROOT/'metrics.json').read_text())
@app.get('/reports/{name}')
def report(name:str,limit:int=100):
    if name not in REPORTS or not 1<=limit<=1000: raise HTTPException(400,'Invalid report or limit')
    path=ROOT/REPORTS[name]
    if not path.exists(): raise HTTPException(404,'Report not generated')
    from itertools import islice
    with path.open() as f: return list(islice(csv.DictReader(f),limit))
class Question(BaseModel):
    question:str
@app.post('/assistant')
def assistant(q:Question):
    text=q.question.lower()
    for words,name,sql in [
        (('monthly','trend'),'monthly','SELECT month,SUM(gmv) FROM fact_order GROUP BY month ORDER BY month'),
        (('category','categories','product'),'categories','SELECT category,SUM(price) FROM fact_item GROUP BY category ORDER BY SUM(price) DESC'),
        (('state','geography','delivery'),'states',"SELECT customer_state,AVG(late) FROM fact_order WHERE order_status='delivered' GROUP BY customer_state")]:
        if any(w in text for w in words): return {'mode':'rule-based template routing','sql':sql,'report':name,'rows':report(name,20)}
    raise HTTPException(400,'Supported topics: monthly trends, categories, state delivery')
