resource "google_bigquery_dataset" "dataset" {
  dataset_id                  = var.dataset_id
  friendly_name               = "Lab 03 Dataset"
  description                 = "Dataset para pruebas de tablas externas"
  location                    = "US"
  default_table_expiration_ms = 3600000
  delete_contents_on_destroy  = true
}

resource "google_storage_bucket" "gcs_bucket" {
  name                        = var.bucket_name
  location                    = "US"
  force_destroy               = true
  uniform_bucket_level_access = true

  lifecycle_rule {
    condition {
      age = 30
    }
    action {
      type = "Delete"
    }
  }
}

resource "google_bigquery_table" "external_web_logs" {
  dataset_id          = google_bigquery_dataset.dataset.dataset_id
  table_id            = "external_web_logs"
  deletion_protection = false

  external_data_configuration {
    autodetect    = true
    source_format = "CSV"
    source_uris   = ["gs://${google_storage_bucket.gcs_bucket.name}/raw/web_logs/*.csv"]

    csv_options {
      quote             = "\""
      skip_leading_rows = 1
    }
  }
}
