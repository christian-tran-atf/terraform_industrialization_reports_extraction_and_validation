output "test_bucket_name" {
  value = google_storage_bucket.test_bucket.name
}

output "cloud_function_service_account_email" {
  value = google_service_account.cloud_function_sa.email
}
