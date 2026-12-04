import streamlit as st
import pandas as pd
import json
from pathlib import Path
r=Path(__file__).resolve().parents[1]/'reports'
st.set_page_config(page_title='Olist | Marketplace Intelligence',layout='wide')
st.title('Olist | Marketplace Intelligence')
st.caption('Brazilian marketplace • historical 2016–2018 • BRL • AI-assisted portfolio case study')
m=json.loads((r/'metrics.json').read_text())
for col,label,value in zip(st.columns(4),['Orders','Merchandise value','Delivered orders','Late delivery rate'],[f"{m['orders']:,}",f"R$ {m['gmv']/1e6:.2f}M",f"{m['delivered']:,}",f"{m['late_rate_delivered_known']:.2%}"]): col.metric(label,value)
page=st.sidebar.radio('Explore',['Executive','Products','Geography','Payments','Customers','Forecast','Quality'])
if page=='Executive':
 d=pd.read_csv(r/'monthly.csv').set_index('month'); st.subheader('Monthly merchandise value and payments'); st.line_chart(d[['gmv','payments']]); st.caption('All statuses; boundary months may be incomplete.'); st.bar_chart(d.orders)
elif page=='Quality':
 st.metric('Orders without items',m['orders_without_items']); st.metric('Orders without payments',m['orders_without_payments']); st.metric('Aggregate payment difference',f"R$ {m['payment_minus_item_and_freight']:,.2f}"); st.warning('Unresolved difference; not profit or loss.')
else:
 file,metric={'Products':('categories','gmv'),'Geography':('states','late_rate'),'Payments':('payments','value'),'Customers':('segments','customers'),'Forecast':('forecast_holdout','actual')}[page]
 d=pd.read_csv(r/f'{file}.csv',index_col=0); st.subheader(page)
 if page=='Forecast': st.line_chart(d); st.caption('Three-month rolling one-step holdout; not production validation.')
 else: st.bar_chart(d.sort_values(metric,ascending=False).head(15)[metric]); st.caption('Geography and customers use delivered orders; products and payments use all statuses.')
 st.dataframe(d); st.download_button('Download report CSV',d.to_csv(),f'{file}.csv')
st.caption('GMV is merchandise value, not corporate revenue or profit. Late rate excludes unknown delivery dates.')
