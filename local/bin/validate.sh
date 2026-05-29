#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/local/bin/airflow-env.sh"

"$ROOT_DIR/.venv/bin/python" -m compileall -q \
  "$ROOT_DIR/dags" \
  "$ROOT_DIR/include" \
  "$ROOT_DIR/local/src" \
  "$ROOT_DIR/plugins"

"$ROOT_DIR/.venv/bin/python" - <<'PY'
from local_airflow.example import build_message

assert build_message("airflow") == "local airflow project is ready: airflow"
PY
