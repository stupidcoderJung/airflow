#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
PYTHON_BIN="${PYTHON_BIN:-/Users/jipibe.j/.local/bin/python3.12}"

if [[ ! -x "$PYTHON_BIN" ]]; then
  PYTHON_BIN="$(command -v python3.12 || true)"
fi

if [[ -z "$PYTHON_BIN" ]]; then
  echo "python3.12 is required. Set PYTHON_BIN=/path/to/python3.12." >&2
  exit 1
fi

cd "$ROOT_DIR"

uv sync \
  --python "$PYTHON_BIN" \
  --no-dev \
  --package apache-airflow

"$ROOT_DIR/local/bin/build-ui.sh"
