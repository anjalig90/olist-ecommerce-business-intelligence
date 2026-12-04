# Olist | Marketplace Business Intelligence
AI-assisted portfolio case study using the historical Brazilian marketplace dataset (2016–2018). Not employment experience.

## Results
99,441 orders; 96,478 delivered; 96,096 unique customer identifiers; R$13.59M merchandise value; R$16.01M recorded payments; 8.11% late delivery among delivered orders with known dates. Late versus on-time mean review: 2.57 versus 4.29. Association is not causation.

## Architecture
Original CSV ZIP → Python profiling and ETL → SQLite order/item/payment facts → four dimensions → 150 SQL metric-by-segment questions → reports and dashboards.

## Reproduce
Download https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce and keep the archive outside Git.
```sh
python -m pip install -r requirements.txt
python src/analyze.py /path/to/archive.zip
python src/warehouse.py
python src/questions.py
python src/advanced_questions.py
streamlit run dashboards/app.py
```
See docs/model.md, docs/power-bi.md and docs/audit.md. Raw data and database are not redistributed. GMV is not profit or corporate revenue. SQLite is the executed dialect; native PBIX and Streamlit runtime are unverified. Forecast holdout is three months only. Null means unknown, not zero.