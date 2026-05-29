#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
UI_DIR="$ROOT_DIR/airflow-core/src/airflow/ui"

if ! command -v pnpm >/dev/null 2>&1; then
  echo "pnpm is required to build Airflow UI assets." >&2
  exit 1
fi

cd "$UI_DIR"
pnpm install --frozen-lockfile
pnpm build
