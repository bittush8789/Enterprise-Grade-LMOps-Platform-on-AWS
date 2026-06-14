variable "environment" {
  type        = string
  description = "Environment name"
}

variable "namespace" {
  type        = string
  default     = "airflow"
  description = "Kubernetes namespace for Airflow"
}
