variable "environment" {
  type        = string
  description = "Environment name"
}

variable "namespace" {
  type        = string
  default     = "vector-db"
  description = "Kubernetes namespace for Vector Database"
}
