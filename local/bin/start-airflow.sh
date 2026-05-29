#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT_DIR/local/bin/airflow-env.sh"

if [[ ! -x "$ROOT_DIR/.venv/bin/airflow" ]]; then
  echo "Airflow is not installed. Run ./local/bin/bootstrap.sh first." >&2
  exit 1
fi

exec "$ROOT_DIR/.venv/bin/airflow" standalone
