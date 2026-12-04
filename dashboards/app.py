import streamlit as st
import pandas as pd
import json
from pathlib import Path
r=Path(__file__).resolve().parents[1]/'reports'
st.set_page_config(page_title='Olist | Marketplace Intelligence',layout='wide')
st.title('Olist | Marketplace Intelligence')
st.caption('Historical marketplace transactions • 2016–2018 • BRL')
m=json.loads((r/'metrics.json').read_text())
for col,label,value in zip(st.columns(4),['Orders','GMV','Delivered','Late rate'],[f"{m['orders']:,}",f"R$ {m['gmv']/1e6:.2f}M",f"{m['delivered']:,}",f"{m['late_rate_delivered_known']:.2%}"]): col.metric(label,value)
page=st.sidebar.radio('Business area',['Executive','Finance','Customers','Products','Sellers','Operations','Experience','Forecast','Geography','Quality'])
def load(name): return pd.read_csv(r/f'{name}.csv')
def show(d,name):
 st.dataframe(d); st.download_button('Download CSV',d.to_csv(index=False),name+'.csv')
if page=='Executive':
 d=load('monthly'); months=st.multiselect('Purchase months',d.month.tolist(),default=d.month.tolist()); d=d[d.month.isin(months)]; st.line_chart(d.set_index('month')[['gmv','payments']]); show(d,'monthly')
elif page=='Finance':
 d=load('payments'); st.bar_chart(d.set_index('payment_type').value); show(d,'payments'); st.metric('Unresolved aggregate difference',f"R$ {m['payment_minus_item_and_freight']:,.2f}")
elif page=='Customers':
 d=load('technique_4'); cohort=st.selectbox('First observed purchase month',d.cohort.unique()); d=d[d.cohort==cohort]; st.line_chart(d.set_index('month').retention_pct); show(d,'cohort'); st.caption('Observed periods only; absent activity periods not displayed in the line chart.')
 full=load('technique_4')
 matrix=full.pivot_table(index='cohort',columns='month',values='retention_pct',aggfunc='first')
 st.subheader('Observed cohort retention matrix')
 st.dataframe(matrix.style.background_gradient(cmap='Blues',axis=None) if False else matrix)
 st.caption('Blank cells are not necessarily zero; see the complete cohort export for observed zero-activity periods.')
 if (r/'cohort_complete.csv').exists():
  complete=load('cohort_complete').pivot(index='cohort',columns='age_months',values='retention_pct')
  st.dataframe(complete.style.format('{:.1f}').highlight_max(axis=0))
 if (r/'rfm_percentile.csv').exists(): show(load('rfm_percentile'),'rfm_percentile')
elif page=='Products':
 d=load('technique_2'); top=st.slider('Top categories',5,30,15); d=d.head(top); st.bar_chart(d.set_index('category').gmv); st.line_chart(d.set_index('category').cumulative_pct); show(d,'categories')
elif page=='Sellers':
 d=load('technique_3'); category=st.selectbox('Category',d.category.unique()); show(d[d.category==category],'sellers')
elif page in ('Operations','Geography'):
 d=load('states'); metric=st.selectbox('Metric',['late_rate','gmv','orders']); st.bar_chart(d.set_index('customer_state')[metric]); show(d,'states')
elif page=='Experience':
 st.bar_chart(pd.DataFrame({'mean review':[m['late_review_mean'],m['on_time_review_mean']]},index=['Late','On time'])); st.caption('Observational association, not causal.')
elif page=='Forecast':
 d=load('forecast_holdout'); st.line_chart(d.set_index('month')); show(d,'forecast'); st.caption('Three-month holdout only.')
else:
 st.metric('Orders without items',m['orders_without_items']); st.metric('Orders without payments',m['orders_without_payments']); d=load('technique_5'); st.metric('Reconciliation exceptions',len(d)); show(d,'exceptions')
if page=='Operations':
 st.subheader('Delivery improvement scenario')
 target=st.slider('Relative reduction in late deliveries (%)',0,50,15)
 baseline=m['late_rate_delivered_known']
 st.metric('Scenario late rate',f'{baseline*(1-target/100):.2%}')
 st.caption('Illustrative scenario, not a forecast; assumes unchanged eligible order population.')
st.caption('Global KPI cards are unfiltered. GMV is not corporate revenue or profit.')
