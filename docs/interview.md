# Interview preparation
1. Why aggregate before joining? Items and payments are separate one-to-many relationships; joining them directly multiplies amounts.
2. What is the fact grain? One row per order, item or payment respectively; never mix grains without aggregation.
3. Why two customer IDs? customer_id identifies an order-linked customer record; customer_unique_id tracks repeat buyers.
4. Why preserve null payments? Missing evidence is not a zero-value transaction; flag and reconcile.
5. Is GMV revenue? No; item price sums do not establish platform fees, costs or recognized revenue.
6. How is late rate calculated? Delivered orders with both actual and estimated dates; compare timestamps and average the binary indicator.
7. What does the review test show? Rank distributions differ; observational confounding prevents causal conclusions.
8. Why use chronological holdout? Random splitting leaks future patterns; shift rolling averages before forecasting.
9. Why choose naive forecast? Lower MAE in this limited three-month comparison; more backtests required.
10. How would you test retention? Randomize eligible buyers, predefine outcome and window, monitor sample ratio and uncertainty.
11. How would you reconcile payment differences? Compare order-level aggregates and exception records; investigate source semantics before assigning cause.
12. What would production require? Data contracts, incremental loads, richer dimensions, monitoring, access controls and longer forecast evaluation.
13. How would you explain your contribution? This is AI-assisted portfolio work; describe only steps you personally reproduced and understand.
