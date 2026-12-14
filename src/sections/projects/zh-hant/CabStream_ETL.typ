#import "../../../template.typ": project

#project("CabStream ETL | 紐約的士數據分析", url: "https://github.com/faketut/CabStream-ETL")
- 構建 Airflow 管道，將紐約的士數據攝取至 GCS 及 BigQuery，轉換為 dbt 數據集市，並在 Looker Studio 中將行程模式可視化。
- 以 Terraform 定義可重現的 GCP 基礎架構，並加入 DAG 邏輯測試及 dbt 數據新鮮度／唯一性檢查。
