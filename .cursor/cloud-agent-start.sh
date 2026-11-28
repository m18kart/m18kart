#!/usr/bin/env bash
set -euo pipefail

STOCK_PREDICTOR=/agent/repos/stock-predictor
if [[ ! -x "${STOCK_PREDICTOR}/.venv/bin/mlflow" ]]; then
  exit 0
fi

cd "${STOCK_PREDICTOR}"
exec .venv/bin/mlflow ui \
  --backend-store-uri "sqlite:///${STOCK_PREDICTOR}/mlflow.db" \
  --host 0.0.0.0 \
  --port 5000