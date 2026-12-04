#!/usr/bin/env bash
# One command to reproduce everything: data -> clean -> validate -> features -> EDA -> models -> tests
set -euo pipefail
cd "$(dirname "$0")"
[ -f data/sample/olist_orders_dataset.csv ] || python -m src.make_sample_data
python -m src.run_pipeline        # stages 1-5, writes data/processed/ and reports/*.json
python -m src.eda                 # figures in reports/figures/
python -m src.train               # MLflow runs + models/best_model.joblib
python -m pytest -q               # tests
echo; echo "Done. Next:  streamlit run dashboard/app.py   |   mlflow ui --backend-store-uri sqlite:///mlflow.db"
