# Capstone Report: AI-Ready Data Engineering & Visualization Workflow
**Student / Group:** ______  **Course:** ______  **GitHub:** https://github.com/<you>/<repo>

> Replace every `TODO` with your own text/screenshots. Re-run on real Olist data first and update all numbers.

## 1. Problem Statement & Objectives
Online marketplaces lose repeat customers when deliveries disappoint. Goal: predict poor reviews (score <= 2) for delivered orders and surface drivers.
- O1: acquire, clean, and validate multi-table data reliably
- O2: explore and visualise the data in an interactive dashboard
- O3: engineer leakage-safe features and a reusable preprocessing pipeline
- O4: compare models with tracked experiments and export the best
- O5: deliver ML-ready datasets and actionable insights

## 2. Dataset & Data Dictionary
Olist Brazilian e-commerce (6 tables: orders, customers, items, payments, reviews, products). TODO: rows per table; target definition; key columns table (name, type, description).

## 3. System Design
TODO: paste the architecture diagram (README pipeline figure) and explain each stage's input/output.
```
raw CSVs -> ingest -> clean -> validate -> features -> EDA -> preprocess -> MLflow -> dashboard
```

## 4. Implementation
| Stage | Module | Evidence (screenshot / output) |
|---|---|---|
| 4.1 Acquisition | `src/ingest.py` | TODO load log |
| 4.2 Cleaning | `src/clean.py` | `reports/cleaning_report.json` table |
| 4.3 Validation | `src/validate.py` | before/after rule table |
| 4.4 EDA | `src/eda.py` | `reports/figures/*.png` |
| 4.5 Feature engineering | `src/features.py` | feature table + leakage note |
| 4.6 Pipeline | `src/pipeline.py` | pipeline diagram (notebook 04) |
| 4.7 Experiment tracking | `src/train.py` | MLflow UI screenshots |

### Cleaning actions (sample run)
Paste `reports/cleaning_report.json` as a table.

### Validation (sample run)
Raw data: 4 of 16 rules fail (duplicate order_id, delivery before purchase, malformed state codes, non-positive price). After cleaning: 16/16 pass.

## 5. Dashboard
TODO: screenshots of all 5 tabs (Overview, Delivery & reviews, Segments, Model, Data quality) with a 1-2 line insight under each.

## 6. Experiment Tracking & Results
Paste `reports/model_comparison.csv`. Include MLflow runs list + compare view screenshots, confusion matrix, `feature_importance.png`.
Discuss: why PR-AUC/F1 over accuracy; why the simple model may win; business reading of precision vs recall.

## 7. Testing
`pytest -q` -> 14 passed (paste screenshot). Categories: validation (3), cleaning (3), features/leakage (3), pipeline (4), model export (1).

## 8. Insights, Limitations, Conclusions
TODO (from your real-data run): top drivers; late vs on-time poor-review rate; recommended actions; limitations; future work.

## 9. Repository & How to Run
Link + the commands from README.
