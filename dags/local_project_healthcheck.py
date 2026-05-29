from __future__ import annotations

import pendulum
from airflow.sdk import DAG, task

from local_airflow.example import build_message


with DAG(
    dag_id="local_project_healthcheck",
    start_date=pendulum.datetime(2026, 1, 1, tz="Asia/Seoul"),
    schedule="@daily",
    catchup=False,
    tags=["local"],
) as dag:

    @task
    def healthcheck() -> str:
        return build_message("airflow")

    healthcheck()
