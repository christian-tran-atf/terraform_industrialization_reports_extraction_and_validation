# resource "google_service_account" "yourservice" {
#   account_id   = "yourservice"
#   display_name = "yourservice"
#   description  = "yourservice to upload files to test-bucket"
# }

resource "google_service_account" "cloud_function_sa" {
  account_id   = "cloud-function-sa"
  display_name = "cloud-function-sa"
  description  = "For Cloud Function cloud-function-sa"
}
