# Local Airflow Runtime

This directory contains local-only runtime helpers for this fork.

Tracked source lives in:

- `dags/` - local DAG definitions
- `local/src/` - shared Python helpers imported by DAGs
- `plugins/` - local Airflow plugins
- `include/` - local files used by DAGs

Runtime state is ignored:

- `local/airflow-home/`
- `local/airflow.log`
- `local/airflow.pid`

## Setup

```bash
./local/bin/bootstrap.sh
```

This syncs the Python workspace from this fork and builds the local UI assets required by the API server.

## Run on Port 8030

```bash
./local/bin/start-airflow-daemon.sh
```

Open http://localhost:8030.

Authentication is configured for local development:

```bash
AIRFLOW__CORE__SIMPLE_AUTH_MANAGER_ALL_ADMINS=True
```

That means local browser access is treated as an anonymous admin session. Do not expose this server outside your machine.

## Stop

```bash
./local/bin/stop-airflow.sh
```

## Validate Local Source

```bash
./local/bin/validate.sh
```
