bq load \
  --source_format=CSV \
  --skip_leading_rows=1 \
  lab07_dataset.employee_data \
  data/employee.csv

bq query --use_legacy_sql=false < sql/07_01_query_as_owner.sql

gcloud iam service-accounts keys create sa-key.json \
  --iam-account=eu-analyst@curso-gcp-bigquery-518100.iam.gserviceaccount.com
