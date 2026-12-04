# Olist | Enterprise Marketplace Business Intelligence

**SQL · Python · SQLite · Dimensional Modeling · Excel · Streamlit · Statistical Analysis**

## Interactive dashboard

[![Open Streamlit dashboard](https://img.shields.io/badge/Streamlit-Open%20dashboard-FF4B4B?logo=streamlit&logoColor=white)](https://olist-ecommerce-business-intelligence-auddbipr6q4wuerp8kwrzz.streamlit.app/)

[Explore the deployed dashboard](https://olist-ecommerce-business-intelligence-auddbipr6q4wuerp8kwrzz.streamlit.app/) — ten business areas, interactive filters and downloadable reports. Automated dashboard smoke tests passed; live browser verification and screenshots remain pending.

## Executive summary
A personal portfolio case study analyzing historical Brazilian marketplace transactions (2016–2018). The project converts nine relational CSV sources into a reproducible analytical database, 150 SQL metric-by-segment questions, five additional advanced SQL analyses, three executed notebooks, management reports and an interactive dashboard application.

| Orders | Merchandise value | Recorded payments | Late delivery rate |
|---:|---:|---:|---:|
| 99,441 | R$13.59M | R$16.01M | 8.11% |

## Business objectives
- Quantify marketplace demand and merchandise value by time, category and geography.
- Evaluate customer retention, fulfillment reliability and review outcomes.
- Understand payment composition and identify reconciliation exceptions.
- Compare simple forecasting baselines using chronological validation.

## Architecture
```mermaid
flowchart TD
 A[9 historical source CSVs] --> B[Python profiling and ETL]
 B --> C[Order-level aggregation and reconciliation]
 B --> D[Item and payment facts]
 C --> E[SQLite analytical database]
 D --> E
 E --> F[Four dimensions and 150 SQL questions]
 F --> G[CSV and JSON results]
 E --> H[Jupyter notebooks]
 G --> I[Streamlit dashboard]
 G --> J[Excel management report]
```

## SQL data model
```mermaid
erDiagram
 DIM_CUSTOMER ||--o{ FACT_ORDER : customer_id
 DIM_MONTH ||--o{ FACT_ORDER : month
 DIM_PRODUCT ||--o{ FACT_ITEM : product_id
 DIM_SELLER ||--o{ FACT_ITEM : seller_id
 FACT_ORDER ||--o{ FACT_ITEM : logical_order_id
 FACT_ORDER ||--o{ FACT_PAYMENT : logical_order_id
```
Three facts at distinct grains, four unique dimension keys. Relationships are logical rather than declared foreign-key constraints. Item and payment records are aggregated separately to avoid fanout. See [detailed ER diagram, keys and SQL example](docs/model.md).

## Key findings
| Finding | Result | Business implication |
|---|---:|---|
| Delivered orders | 96,478 | Use delivered cohort for fulfillment metrics |
| Median delivery time | 10.22 days | Monitor delivery exceptions |
| Late vs on-time mean review | 2.57 vs 4.29 | Investigate fulfillment reliability; association is not causation |
| Repeat buyer rate | 3.00% | Evaluate prospective retention experiments |
| Naive vs rolling-3 forecast MAE | R$67,532 vs R$82,874 | Extend chronological backtesting |
| Orders missing item records | 775 | Investigate source completeness |
| Orders missing payment records | 1 | Reconcile exceptions |
| Payments minus merchandise and freight | R$165,318.88 | Unresolved difference, not profit or loss |

## Explore the project
| Component | Link |
|---|---|
| Detailed methodology and KPI dictionary | [Methodology](docs/methodology.md) |
| SQL model and ERD | [Data model](docs/model.md) |
| Initial 55 SQL questions | [SQL](sql/business_questions.sql) |
| Additional 95 SQL questions | [SQL](sql/advanced_questions.sql) |
| Executed notebooks | [Notebooks](notebooks/) |
| Calculated results and Excel workbook | [Reports](reports/) |
| Dashboard source | [Streamlit](dashboards/app.py) |
| Business recommendations | [Recommendations](docs/recommendations.md) |
| Power BI implementation | [Guide](docs/power-bi.md) |
| Reproducibility audit | [Audit](docs/audit.md) |

## Advanced analytics and visual reporting

- [Five advanced SQL analyses](sql/advanced_techniques.sql): window functions, Pareto contribution, seller ranking, cohort activity and reconciliation.
- [150 business questions explained](docs/questions_explained.md)
- [Source-column inventory](reports/source_dictionary.csv) and [analytical dictionary](docs/data_dictionary.md)
- [Data lineage](docs/lineage.md)
- [Executed visualization notebook](notebooks/visual_analysis.ipynb)
- [Enhanced Excel dashboard](reports/management_enhanced.xlsx)
- [Advanced validation](docs/advanced_validation.md)

All five advanced result CSVs are published in reports/technique_1.csv through reports/technique_5.csv. The local execution recorded 1,688 result rows across these analyses. The dashboard source is published; live runtime and native Power BI validation remain outstanding.

## Advanced business analytics

[Executed customer, basket, seller and journey findings](docs/analyst-findings.md) | [Reproduction script](src/analyst_final.py) | [Power BI report specification](docs/power-bi-analyst.md).

The local historical warehouse run produced four customer segments, 18 category pairs, 627 seller scorecards and three journey stages. Native Power BI authoring remains pending.

## Final analyst release

[Measured validation and decision plan](docs/final-release.md) · [Final analytics source](src/final_metrics.py) · [Percentile RFM summary](reports/rfm_percentile.csv).

Fresh local source rebuild passed 150 business queries and dimension checks. Composite index benchmark: 12.61 ms to 4.69 ms median, identical result. Extended forecasting covers 14 months. Native Power BI and live browser validation remain pending.

## Enterprise extensions

- [Operational guide](docs/enterprise.md): batch ETL, RFM, quality checks, SQL benchmark, FastAPI, template-based assistant and Docker.
- [Proposed A/B experiment](docs/experiment.md)
- [Business case study](docs/case-study.md)
- [Career materials and presentation outlines](docs/career-materials.md)
- [Enterprise CI](.github/workflows/enterprise.yml): synthetic database tests, API checks and Docker build. Enterprise CI passed synthetic database and API tests and Docker build; full historical-data enterprise pipeline execution remains pending.

## Reproduce locally
Download the nine CSVs as a ZIP from the [original Olist dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce). Keep the raw ZIP outside Git.
```sh
python -m pip install -r requirements.txt
python src/analyze.py /path/to/archive.zip
python src/warehouse.py
python src/questions.py
python src/advanced_questions.py
streamlit run dashboards/app.py
```

## Validation and limitations
The recorded local audit reports source total reconciliation, four dimension integrity checks, execution of 150 queries and two notebooks. All ten dashboard sections passed automated smoke tests; live browser inspection, native PBIX and clean-clone ETL reproducibility remain pending. The data is historical; GMV is not corporate revenue or profit; missing values are not zeros. Forecast evaluation is limited to three months. This is a portfolio case study, not employment experience. Raw data is not redistributed.

## Future improvements
Daily calendar and conformed dimensions, explicit SQL constraints, incremental ingestion, data contracts, automated dashboard tests, expanded forecasting and a prospective retention experiment.

## Portfolio and interview resources

- [62-question analyst interview guide](docs/analyst-interview-guide.md)
- [Portfolio website integration](docs/portfolio-integration.md)
- [Dashboard validation run](https://github.com/anjalig90/olist-ecommerce-business-intelligence/actions/runs/47264908512)
- [Enterprise validation run](https://github.com/anjalig90/olist-ecommerce-business-intelligence/actions/runs/47264908544)
