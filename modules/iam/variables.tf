variable "environment" {
  type        = string
  description = "Environment name"
}

variable "eks_cluster_name" {
  type        = string
  description = "Name of the EKS Cluster"
}

variable "oidc_provider_url" {
  type        = string
  default     = ""
  description = "EKS Cluster OIDC provider URL (excluding https://)"
}

variable "oidc_provider_arn" {
  type        = string
  default     = ""
  description = "EKS Cluster OIDC provider ARN"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Resource tags"
}
