# Recruiter and interview materials
## Resume project bullets (use after independently reproducing and understanding the work)
- Developed an Olist marketplace analytics case study covering 99K historical orders across nine relational datasets, using Python, SQLite and dimensional modeling.
- Analyzed R$13.59M merchandise value through 155 SQL queries, including window functions, cohort analysis, Pareto contribution and reconciliation.
- Built interactive Streamlit reporting across ten business areas and Excel management reports; documented KPI definitions, lineage and data-quality limitations.
## 30-second introduction
This portfolio case study explores historical marketplace performance using SQL and Python. It separates order, item and payment grains to prevent double counting, then reports demand, delivery, retention and financial exceptions through Streamlit and Excel. The key lesson is that reliable business metrics start with correct grain and reconciliation.
## Interview preparation
1. Why separate facts? One-to-many joins multiply rows and inflate totals.
2. GMV vs revenue? GMV is item price total, not marketplace commission or profit.
3. Customer ID vs unique ID? Order-linked customer records differ from persistent buyer identity.
4. How validate ETL? Reconcile totals, key uniqueness, orphans and row counts.
5. Why left join aggregates? Preserve orders with missing child records.
6. What is late rate? Delivered orders with known actual and estimated dates, averaged late flag.
7. Is review difference causal? No; confounding and selection remain.
8. How define RFM? Latest observed purchase reference, delivered order count and merchandise total.
9. Why frequency ties matter? Many single buyers share scores; quantiles are not balanced.
10. What does cohort retention omit? Missing activity periods are not zero-filled.
11. Why use LAG? Compare prior observed month; gaps require a calendar spine.
12. What is Pareto? Cumulative category GMV share sorted descending.
13. Why DENSE_RANK? Preserve ties within category; top five ranks can exceed five rows.
14. How benchmark indexes? Same query and parameters, query plans, repeated warm-cache timings, equal results.
15. What is the experiment unit? Persistent customer ID, randomized before outreach.
16. Why ITT? Preserve randomization regardless of treatment compliance.
17. What are guardrails? Complaints, opt-outs, cancellations and contribution margin if available.
18. How avoid forecast leakage? Shift inputs before rolling and use chronological holdout.
19. Why API allowlist? Restrict report paths and avoid arbitrary SQL.
20. Is assistant generative AI? No, deterministic routing to fixed templates.
21. What does Docker provide? Repeatable environment packaging, not proof of production readiness.
22. What remains? Real-data extension run, full reproducibility, live screenshots and native Power BI.
## LinkedIn carousel copy (eight slides)
1. From nine datasets to marketplace intelligence.
2. Business question: where are demand and fulfillment risks?
3. Architecture: Python ETL → SQLite facts → SQL analytics → dashboards.
4. Scale: 99,441 orders; R$13.59M GMV.
5. Delivery: 8.11% late; reviews 2.57 vs 4.29 (association).
6. Customer retention: 3% observed repeat buyers; proposed randomized experiment.
7. Financial quality: R$165K unresolved aggregate difference, not loss.
8. Explore the GitHub repository and Streamlit dashboard. Historical portfolio case study.
## Executive presentation outline (ten slides)
1. Title and objective
2. Business questions and scope
3. Nine sources and data model
4. ETL and reconciliation controls
5. Marketplace demand and category concentration
6. Fulfillment and customer experience
7. Retention and experiment design
8. Financial exceptions and forecast limitations
9. Reporting and enterprise extensions
10. Recommendations, limitations and next steps
