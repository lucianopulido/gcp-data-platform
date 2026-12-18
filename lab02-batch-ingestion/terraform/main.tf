resource "google_bigquery_dataset" "dataset" {
  dataset_id                  = var.dataset_id
  friendly_name               = "Lab 02 Dataset"
  description                 = "Dataset para pruebas de ingesta en Batch"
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
