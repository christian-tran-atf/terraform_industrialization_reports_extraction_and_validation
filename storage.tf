resource "google_storage_bucket" "test_bucket" {
  name     = "${var.project_id}-test-bucket"
  location = var.region
}

data "google_storage_project_service_account" "gcs_account" {
}

# resource "google_storage_bucket_iam_member" "sa_yourservice_is_test_bucket_object_user" {
#   bucket = google_storage_bucket.test_bucket.name
#   role   = "roles/storage.objectUser"
#   member = "serviceAccount:${google_service_account.yourservice.email_address}"
# }

resource "google_storage_bucket_iam_member" "user_email_is_test_bucket_object_user" {
  bucket = google_storage_bucket.test_bucket.name
  role   = "roles/storage.objectUser"
  member = "user:${var.user_email}"
}
