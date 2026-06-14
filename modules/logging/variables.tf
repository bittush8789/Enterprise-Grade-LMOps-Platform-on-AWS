variable "environment" {
  type        = string
  description = "Environment name"
}

variable "namespace" {
  type        = string
  default     = "logging"
  description = "Kubernetes namespace for logging stack"
}
