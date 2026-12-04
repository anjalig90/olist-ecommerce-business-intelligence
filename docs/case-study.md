# Marketplace intelligence case study
## Decision context
A historical Brazilian marketplace needs visibility into demand, fulfillment, customer experience and payment completeness. This portfolio analysis uses nine Olist CSVs from 2016–2018, not current business operations.
## Method
Profile sources, aggregate items/payments/reviews independently at order grain, reconcile totals, build three facts and four dimensions, then publish SQL results, notebooks, Excel and Streamlit. Avoid joining multiple one-to-many facts directly.
## Findings and actions
- 99,441 orders and R$13.59M GMV: monitor monthly demand, noting incomplete edge months.
- 8.11% late delivery among delivered orders with known dates: prioritize exception monitoring by state and volume.
- Mean review 2.57 late versus 4.29 on time: investigate operational causes; observational association only.
- 3.00% observed repeat buyers: design a randomized retention experiment, not a claim of causal lift.
- R$165,318.88 aggregate payment difference: reconcile records before interpreting financial impact.
- Naive forecast MAE R$67,532 versus rolling-three R$82,874: expand backtesting before operational use.
## Delivery
Published dashboard, 155 SQL queries, three notebooks, Excel, data model and lineage. Enterprise extensions include batch orchestration, quality gates, RFM, index benchmark, API and template assistant; real-data execution of extensions requires the archive. No production SLA, live API or native PBIX claimed.
