#!/usr/bin/env bash
set -euo pipefail

if ! dpkg -s python3.12-venv >/dev/null 2>&1; then
  sudo DEBIAN_FRONTEND=noninteractive apt-get update -qq
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq \
    python3.12-venv build-essential git curl ca-certificates
fi

STOCK_PREDICTOR=/agent/repos/stock-predictor
if [[ ! -d "${STOCK_PREDICTOR}/.git" ]]; then
  git clone --depth 1 https://github.com/m18kart/stock-predictor.git "${STOCK_PREDICTOR}"
fi

cd "${STOCK_PREDICTOR}"
if [[ ! -d .venv ]]; then
  python3 -m venv .venv
fi
.venv/bin/pip install -q -U pip
.venv/bin/pip install -q -r requirements.txt mlflow