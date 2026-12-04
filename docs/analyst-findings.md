# Advanced business findings
Local execution against the existing historical SQLite warehouse produced four customer segments (93,358 delivered buyers), 18 category pairs with at least ten shared delivered orders, 627 sellers with at least 30 delivered orders and three journey stages. Customer counts and GMV reconciled; support, confidence and seller late rates passed range checks.
| Segment | Buyers | GMV BRL |
|---|---:|---:|
| Older repeat | 2182 | 561839.59 |
| Older single | 72586 | 10004345.31 |
| Recent repeat | 619 | 166569.16 |
| Recent single | 17971 | 2488744.05 |
Recency uses the last observed delivered purchase; recent means within 90 days. This is a transparent rule-based RFM profile, not the separate percentile scoring implementation.
Basket: bed_bath_table and furniture_decor co-occurred in 70 orders but lift was only 0.1155. The strongest lift among retained pairs was bed_bath_table and home_confort (43 orders, lift 1.1414). Low support limits promotion recommendations; test rather than assume lift.
Seller scorecards attribute order-level delivery and review outcomes to participating sellers, not causal seller responsibility; multi-seller orders appear in multiple scorecards.
Journey: median approval 0.0143 days, approval to carrier 1.8492 days, carrier to customer 7.1003 days. The middle stage has 1,350 negative durations; exclude these from duration summaries and investigate source chronology. Carrier-to-customer p90 is 18.9014 days.
Decision plan: operations investigates negative durations and long transit; customer team tests retention outreach; merchandising validates basket hypotheses. Proposed success measures: known-date late rate, 30-day repeat purchase rate, incremental basket attachment. No realized improvements claimed.
Reproduce: python src/analyst_final.py after building the warehouse. Local execution used an existing database, not a fresh clone.
