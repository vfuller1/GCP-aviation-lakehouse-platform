variable "project_id" {
  description = "The GCP Project ID"
  default     = "gcp-lakehouseproject"
}

variable "region" {
  description = "The default region for resources"
  default     = "us-central1"
}

variable "enable_databricks" {
  description = "Enable Databricks workspace provisioning"
  type        = bool
  default     = false
}

variable "databricks_host" {
  description = "Databricks workspace host URL (for example: https://<workspace>.gcp.databricks.com)"
  type        = string
  default     = null
  nullable    = true
}

variable "databricks_token" {
  description = "Databricks personal access token"
  type        = string
  sensitive   = true
  default     = null
  nullable    = true
}

variable "databricks_account_id" {
  description = "Databricks account ID for workspace provisioning"
  type        = string
  default     = null
  nullable    = true
}

variable "enable_gke" {
  description = "Enable GKE Autopilot cluster, Artifact Registry, and pipeline IAM resources"
  type        = bool
  default     = false
}

variable "enable_vertex_ai" {
  description = "Enable Vertex AI APIs, service account, and AI data foundations"
  type        = bool
  default     = false
}

variable "vertex_embedding_model" {
  description = "Vertex AI text embedding model used by the RAG pipeline"
  type        = string
  default     = "text-embedding-005"
}

variable "vertex_reasoning_model" {
  description = "Vertex AI reasoning model used for natural-language analytics"
  type        = string
  default     = "gemini-2.5-flash"
}

variable "vector_dimension" {
  description = "Embedding vector dimensionality for aviation intelligence retrieval"
  type        = number
  default     = 768
}

variable "enable_vector_search" {
  description = "Enable Vertex AI Vector Search index for semantic retrieval"
  type        = bool
  # Enabled by default so infra deploys include Vector Search resources.
  # Keep true in main to ensure retrieval service receives vector index env vars.
  default = true
}

variable "deploy_vector_index" {
  description = "Deploy the Vector Search index to its endpoint (serving nodes bill 24/7 while deployed). Turn on ~40 min before a demo, off after. When false, the retrieval service answers via its BigQuery fallback."
  type        = bool
  default     = false
}

variable "enable_waf" {
  description = "Create the Cloud Armor WAF policy (billed monthly per policy and rule even when unattached)"
  type        = bool
  default     = false
}
