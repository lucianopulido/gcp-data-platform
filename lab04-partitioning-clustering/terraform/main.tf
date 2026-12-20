resource "google_bigquery_dataset" "dataset" {
  dataset_id                  = var.dataset_id
  friendly_name               = "Lab 04 Dataset"
  description                 = "Dataset para pruebas de Particionado y Clustering"
  location                    = "US"
  default_table_expiration_ms = 3600000
  delete_contents_on_destroy  = true
}

resource "google_bigquery_table" "transactions_optimized" {
  dataset_id          = google_bigquery_dataset.dataset.dataset_id
  table_id            = "transactions_optimized"
  deletion_protection = false

  time_partitioning {
    type  = "DAY"
    field = "transaction_date"
  }

  clustering = ["store_id"]

  schema = <<EOF
[
  {"name": "transaction_id", "type": "INTEGER", "mode": "REQUIRED"},
  {"name": "customer_id", "type": "STRING", "mode": "REQUIRED"},
  {"name": "transaction_date", "type": "DATE", "mode": "REQUIRED"},
  {"name": "amount", "type": "FLOAT", "mode": "NULLABLE"},
  {"name": "store_id", "type": "STRING", "mode": "NULLABLE"}
]
EOF
}
