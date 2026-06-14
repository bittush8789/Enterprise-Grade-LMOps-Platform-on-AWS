variable "environment" {
  type        = string
  description = "Environment name"
}

variable "namespace" {
  type        = string
  default     = "kubeflow"
  description = "Kubernetes namespace for Kubeflow Components"
}
