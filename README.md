# Olist Customer Analytics - AI-Ready Data Engineering & Visualization Platform

An end-to-end workflow that turns raw e-commerce tables into **validated data, dashboards, an ML-ready dataset,
a reusable preprocessing pipeline, tracked experiments and an exported model**.

**Business problem:** predict which delivered orders will receive a poor review (score <= 2) and show operations
teams what drives it (late delivery, freight burden, category, region) so they can intervene early.

```
raw CSVs -> ingest -> clean -> validate -> features -> EDA -> preprocess pipeline -> MLflow models -> dashboard
              |         |         |           |          |            |                  |             |
           ingest.py clean.py validate.py features.py  eda.py    pipeline.py         train.py    dashboard/app.py
```

| Requirement | Where |
|---|---|
| Data acquisition | `src/ingest.py` (Kaggle download or bundled sample) |
| Cleaning | `src/clean.py` -> `reports/cleaning_report.json` |
| Validation | `src/validate.py` (16 rules, fails loudly) -> `reports/validation_*.json` |
| EDA | `src/eda.py`, `notebooks/02_eda.ipynb` -> `reports/figures/` |
| Visualization | `dashboard/app.py` (Streamlit, 5 tabs, filters, live predictor) |
| Feature engineering | `src/features.py` (24 features, leakage-safe) |
| Reusable pipeline | `src/pipeline.py` (`ColumnTransformer` + custom `Winsorizer`, saved inside the model) |
| Experiment tracking | `src/train.py` (MLflow: 4 models, params, metrics, confusion matrices, model artifacts) |
| ML-ready outputs | `data/processed/ml_ready_{train,test}.parquet`, `models/best_model.joblib` |
| Testing | `tests/test_pipeline.py` (14 tests) |

## Quick start

```bash
python -m venv .venv && source .venv/bin/activate      # Windows: .venv\Scripts\activate
pip install -r requirements.txt

./run_all.sh            # runs everything (or run the steps below one by one)
```

Step by step:

```bash
python -m src.make_sample_data     # (optional) regenerate the synthetic sample in data/sample/
python -m src.run_pipeline         # ingest -> clean -> validate -> features -> ML-ready parquet
python -m src.eda                  # EDA figures
python -m src.train                # train + log 4 models to MLflow, export best model
pytest -q                          # run tests
streamlit run dashboard/app.py     # dashboard  -> http://localhost:8501
mlflow ui --backend-store-uri sqlite:///mlflow.db    # experiments -> http://127.0.0.1:5000
```

## Using the real Olist data

The repo ships with a **synthetic sample that has the exact Olist schema** (with deliberately injected dirty data)
so everything runs offline. To use the real dataset:

```bash
pip install kaggle                  # and place your API token at ~/.kaggle/kaggle.json
python -m src.ingest --download     # fills data/raw/ from kaggle.com/datasets/olistbr/brazilian-ecommerce
./run_all.sh
```
`data/raw/` takes priority over `data/sample/` automatically. Re-run, then **update the numbers and screenshots
in your report** - results on synthetic data are for demonstration only.

## Repository layout

```
├── data/{raw,sample,processed}/   raw (gitignored) | committed sample | generated outputs
├── notebooks/                     01 acquisition+cleaning+validation, 02 EDA, 03 features, 04 pipeline, 05 modeling
├── src/                           all logic (tested); notebooks are thin wrappers around it
├── dashboard/app.py               Streamlit dashboard
├── models/                        best_model.joblib (+ metadata)
├── reports/                       figures, cleaning/validation reports, model comparison, feature importance
├── tests/                         pytest suite
└── CAPSTONE_REPORT.md             report skeleton for ZOSIMA
```

## Design decisions

- **Leakage control:** review text/date are never features; only information available at delivery time is used.
  `tests/` asserts this.
- **Fit on train only:** the preprocessor is fitted on the training split; tests check this and unseen categories.
- **Imbalance (~13% positive):** models are compared on ROC-AUC and PR-AUC plus F1/precision/recall, not accuracy;
  a dummy baseline is logged for reference.
- **Fail loudly:** `validate_tables` raises `ValidationError` so bad data never reaches modeling.
- **One artifact, whole pipeline:** `best_model.joblib` contains preprocessing + model, so inference needs raw features only.

## Limitations / future work
Tabular features only (no review text, which would leak); no hyper-parameter search; threshold chosen at 0.5 / base rate;
could add Great Expectations, Prefect/Airflow scheduling and SHAP.
