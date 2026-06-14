variable "environment" {
  type        = string
  description = "Environment name"
}

variable "namespace" {
  type        = string
  default     = "monitoring"
  description = "Kubernetes namespace for monitoring stack"
}
