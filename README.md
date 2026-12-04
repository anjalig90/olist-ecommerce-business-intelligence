# Olist | Marketplace Business Intelligence

AI-assisted portfolio case study using the historical Brazilian Olist marketplace dataset (2016–2018). Demonstrates relational ETL, SQL, Python, reporting, statistical analysis and forecasting.

## Reproduce
Download the nine CSVs as a ZIP from https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce. Keep the ZIP outside Git. From repository root, run:
```sh
python -m pip install -r requirements.txt
python src/analyze.py /path/to/archive.zip
python src/warehouse.py
python src/questions.py
python src/advanced_questions.py
streamlit run dashboards/app.py
```
## Results
99,441 orders; BRL 13.59M merchandise value across all statuses; 8.11% late rate among delivered orders with known dates. See reports/metrics.json and reports/advanced_answers.csv. The 150 SQL questions comprise 55 initial and 95 additional metric-by-segment analyses. Null results mean unavailable, not zero.

## Limitations
GMV is not corporate revenue or profit. Observational associations are not causal. Forecast evaluation covers three months only. Raw data is not redistributed. SQLite is the executed SQL dialect; native Power BI and Streamlit runtime require separate validation. AI-assisted implementation, not employment experience.

## Validation
See docs/audit.md. Both notebooks were re-executed, and all 150 queries reran from the original archive. Dashboard runtime remains unverified.
