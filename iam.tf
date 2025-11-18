// Grant pubsub.publisher permission to storage project service account
resource "google_project_iam_binding" "google_storage_project_service_account_is_pubsub_publisher" {
  project = var.project_id
  role    = "roles/pubsub.publisher"

  members = [
    "serviceAccount:${data.google_storage_project_service_account.gcs_account.email_address}"
  ]
}

resource "google_project_iam_member" "cloud_function_sa" {
  project = var.project_id
  for_each = {
    for role in [
      "roles/cloudfunctions.serviceAgent",
      "roles/eventarc.eventReceiver",
    ] : role => role
  }
  role   = each.value
  member = "serviceAccount:${google_service_account.cloud_function_sa.email}"
}
