#import "../../../template.typ": project

#project("CabStream ETL", url: "https://github.com/faketut/CabStream-ETL")
- Built an Airflow pipeline that lands NYC taxi data in GCS and BigQuery, models it into dbt marts, and serves trip patterns in Looker Studio.
// - Provisioned the GCP stack with Terraform and gated every load with DAG logic tests plus dbt freshness and uniqueness checks.
