gcloud sql instances describe postgres-lab09-instance --format="value(ipAddresses.ipAddress)"

psql "sslmode=disable host=IP_PUBLICA_CLOUD_SQL dbname=operational_db user=bq_user"

bq query --use_legacy_sql=false < sql/09_01_seed_postgresql.sql
bq query --use_legacy_sql=false < sql/09_02_federated_join.sql

bq query --use_legacy_sql=false \
  "INSERT INTO \`lab09_dataset.order_summaries\` (customer_id, total_orders, total_spent) VALUES
  ('C101', 5, 350.50),
  ('C102', 12, 780.00),
  ('C103', 2, 120.00),
  ('C104', 20, 1100.20);"
