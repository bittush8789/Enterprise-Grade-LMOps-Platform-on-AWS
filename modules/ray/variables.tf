variable "environment" {
  type        = string
  description = "Environment name"
}

variable "namespace" {
  type        = string
  default     = "ray-system"
  description = "Kubernetes namespace for Ray operator and clusters"
}
