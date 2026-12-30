bq load \
  --source_format=CSV \
  --skip_leading_rows=1 \
  lab05_dataset.ecommerce_sales \
  ../data/sales.csv
