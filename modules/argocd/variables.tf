variable "environment" {
  type        = string
  description = "Environment name"
}

variable "namespace" {
  type        = string
  default     = "argocd"
  description = "Kubernetes namespace for ArgoCD"
}
