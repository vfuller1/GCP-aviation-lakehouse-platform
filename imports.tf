# Import existing resources into Terraform state when they already exist.
# This avoids 409 Already Exists failures in CI while keeping declarative management.

import {
  to = google_bigquery_dataset.analytics_layer
  id = "projects/${var.project_id}/datasets/aviation_analytics"
}

import {
  to = google_storage_bucket.medallion_buckets["bronze"]
  id = "${var.project_id}-bronze"
}

import {
  to = google_storage_bucket.medallion_buckets["silver"]
  id = "${var.project_id}-silver"
}

import {
  to = google_storage_bucket.medallion_buckets["gold"]
  id = "${var.project_id}-gold"
}

# Recreated by the pipeline workflow (it holds the Cloud Run retrieval image).
import {
  to = google_artifact_registry_repository.pipeline[0]
  id = "projects/${var.project_id}/locations/${var.region}/repositories/aviation-pipeline"
}

# Created by an earlier partial apply that never recorded it in state.
import {
  to = google_bigquery_table.monitoring_token_usage_v
  id = "projects/${var.project_id}/datasets/aviation_analytics/tables/monitoring_token_usage_v"
}
