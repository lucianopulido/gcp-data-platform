bq load \
  --source_format=CSV \
  --skip_leading_rows=1 \
  lab06_dataset.customer_features \
  ../data/customers_features.csv
