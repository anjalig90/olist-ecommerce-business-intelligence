# Analytical methodology and business interpretation

## Business objective
Evaluate marketplace demand, customer experience, seller/product performance, payment composition and reporting reliability using historical 2016–2018 transactions. All monetary values are BRL. This is a retrospective portfolio case study, not an internal company engagement.

## ETL
Read nine source CSVs from the ZIP. Join orders to customer records with many-to-one validation. Parse date columns with invalid values coerced to missing. Aggregate item price, freight and count, payment value and mean review independently by order_id. Left join these aggregates to orders. Calculate purchase month, elapsed delivery days and late flag only when both delivery timestamps exist. Reconcile order count and three monetary totals against source tables. Enrich item rows with product metadata and translated category (Unknown when translation missing). Persist order, item and payment facts to SQLite and build dimensions separately.

## KPI dictionary
| KPI | Definition | Recorded result |
|---|---|---:|
| Orders | Count of order fact rows, all statuses | 99,441 |
| Delivered orders | order_status = delivered | 96,478 |
| Unique customers | Distinct customer_unique_id, all statuses | 96,096 |
| GMV | Sum item price, all statuses | R$13,591,643.70 |
| Freight | Sum item freight charges | R$2,251,909.54 |
| Payments | Sum recorded payment values | R$16,008,872.12 |
| Delivered GMV | Item price for delivered orders | R$13,221,498.11 |
| Late rate | Mean late flag among delivered orders with known dates | 8.11% |
| Median delivery | Median purchase-to-delivery elapsed days, delivered orders | 10.22 days |
| Repeat buyer rate | Delivered buyers with more than one delivered order / delivered buyers | 3.00% |

GMV is not platform revenue or profit. Payments are recorded values, not verified cash settlement. Missing values are not zeros. Rates use eligible records, not necessarily all orders.

## Customer experience
Late orders have mean order review 2.57 (7,661 reviewed orders), versus 4.29 (88,163) for on-time orders. Mann–Whitney U compares rank distributions; the stored p-value underflows to zero at numerical precision, not literally zero. The result supports investigating delivery reliability, not a causal effect. Control for category, geography and seller mix in follow-up work.

## Retention
Segment delivered buyers using frequency and recency relative to the latest delivered purchase: repeat (>1 order), recent single (one order, <=90 days), older single (one order, >90 days). Monetary value is delivered GMV. The historical observation window and customer identifier limitations constrain interpretation. Test any retention campaign prospectively rather than claiming uplift.

## Forecast
Use monthly all-status GMV from January 2017 to August 2018. Compare prior-month naive forecast against shifted trailing three-month mean on June–August 2018, rolling one-step ahead. MAE is R$67,532.39 versus R$82,873.80. Naive wins this short holdout; neither is validated for production. Expand rolling backtests and compare seasonal baselines.

## Reconciliation
775 orders lack item aggregates and one lacks a payment aggregate. Recorded payments minus merchandise and freight totals equal R$165,318.88. Investigate order-level differences and source definitions; this is not an established financial loss, refund or profit.

## SQL coverage
55 initial questions cover month, state, order status, category, seller and payment type. 95 additional questions combine weekday, hour, basket size, customer purchase frequency and merchandise bands with 19 operational and financial measures. They are distinct metric-by-segment analyses, not 150 distinct statistical techniques. See the SQL scripts and answer CSVs.

## Action plan
Prioritize delivery exception monitoring, reconcile payment discrepancies, test retention offers with randomized assignment, and extend forecast evaluation. Track late rate, review coverage, repeat rate and reconciliation exceptions. No intervention outcomes have been measured.
