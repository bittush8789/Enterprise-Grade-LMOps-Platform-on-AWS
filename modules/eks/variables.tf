variable "environment" {
  type        = string
  description = "Environment name"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID where EKS will be deployed"
}

variable "subnet_ids" {
  type        = list(string)
  description = "Private Subnet IDs where worker nodes will reside"
}

variable "cluster_role_arn" {
  type        = string
  description = "IAM Role ARN for the EKS Control Plane"
}

variable "node_role_arn" {
  type        = string
  description = "IAM Role ARN for EKS worker nodes"
}

variable "cluster_sg_id" {
  type        = string
  description = "Security Group ID of the EKS Cluster control plane"
}

variable "nodes_sg_id" {
  type        = string
  description = "Security Group ID of EKS worker nodes"
}

variable "kms_key_arn" {
  type        = string
  description = "KMS Key ARN for EKS envelope encryption of secrets"
}

variable "gpu_instance_types" {
  type        = list(string)
  default     = ["g5.2xlarge"]
  description = "GPU instance types for deep learning/inference workloads"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Resource tags"
}
