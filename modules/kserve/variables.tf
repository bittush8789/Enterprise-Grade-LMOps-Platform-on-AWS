variable "environment" {
  type        = string
  description = "Environment name"
}

variable "namespace" {
  type        = string
  default     = "kserve"
  description = "Kubernetes namespace for KServe"
}
