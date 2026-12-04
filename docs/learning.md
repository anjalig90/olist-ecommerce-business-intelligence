# Implementation and interview guide
1. Inspect CSV grains and keys; reproduce source totals. Explain why order items and payments cannot be directly joined without fanout.
2. Run analyze.py and inspect the order fact. Explain left joins, missing values, datetime conversion and reconciliation assertions.
3. Run warehouse.py. Explain dimension uniqueness, order-level versus item-level grain, and why customer_unique_id identifies repeat buyers.
4. Run both question scripts. Practice GROUP BY, CASE, NULLIF, window functions and conditional averages. Reproduce one query by hand and compare its denominator.
5. Interpret late delivery versus reviews. Why Mann–Whitney? It compares ranks without assuming normally distributed scores; it does not establish causation.
6. Explain forecast leakage: shift historical series before rolling means, evaluate only later observations, compare MAE to a baseline.
7. Run the dashboard locally. Explain how to distinguish GMV, freight and payments; never call GMV profit.
8. Interview: What would you do with missing payments? Preserve the missingness, flag exceptions, reconcile with source systems rather than impute financial transactions.
9. Interview: How would you validate a retention intervention? Randomize eligible customers, predefine outcome and window, check sample ratio and report uncertainty.
10. Interview: What would you improve? Full date dimension, seller attributes, cohort censoring, larger forecast backtest and deployment monitoring.
