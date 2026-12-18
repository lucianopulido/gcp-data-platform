gcloud storage cp ../data/ecommerce_users.csv gs://curso-gcp-bigquery-518100-bq-batch-ingestion-bucket/raw/users/ecommerce_users.csv
gcloud storage cp ../data/products.jsonl gs://curso-gcp-bigquery-518100-bq-batch-ingestion-bucket/raw/products/products.json

bq load \
  --source_format=CSV \
  --skip_leading_rows=1 \
  --schema=../schemas/ecommerce_users_schema.json \
  lab02_dataset.users \
  gs://curso-gcp-bigquery-518100-bq-batch-ingestion-bucket/raw/users/ecommerce_users.csv

bq load \
  --autodetect \
  --source_format=NEWLINE_DELIMITED_JSON \
  lab02_dataset.products \
  gs://curso-gcp-bigquery-518100-bq-batch-ingestion-bucket/raw/products/products.jsonl

bq query --use_legacy_sql=false < sql/02_verify_batch_data.sql
