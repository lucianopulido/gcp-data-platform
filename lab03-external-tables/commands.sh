gcloud storage cp data/web_logs.csv gs://curso-gcp-bigquery-518100-bq-external-tables-bucket/raw/web_logs/web_logs_2.csv

bq query --use_legacy_sql=false < sql/03_query_external_table.sql
