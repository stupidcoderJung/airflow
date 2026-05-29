#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
SESSION_NAME="${AIRFLOW_TMUX_SESSION:-local-airflow}"

if ! command -v tmux >/dev/null 2>&1; then
  echo "tmux is required for detached local Airflow. Run ./local/bin/start-airflow.sh in a terminal instead." >&2
  exit 1
fi

if tmux has-session -t "$SESSION_NAME" 2>/dev/null; then
  echo "Airflow tmux session already exists: $SESSION_NAME"
  exit 0
fi

cd "$ROOT_DIR"
tmux new-session -d -s "$SESSION_NAME" "cd '$ROOT_DIR' && exec ./local/bin/start-airflow.sh > local/airflow.log 2>&1"
tmux display-message -p -t "$SESSION_NAME" "#{pane_pid}" > "$ROOT_DIR/local/airflow.pid"
