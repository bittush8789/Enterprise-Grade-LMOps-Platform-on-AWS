variable "environment" {
  type        = string
  description = "Environment name"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "subnet_ids" {
  type        = list(string)
  description = "Private Subnet ID to deploy the OpenSearch cluster"
}

variable "security_group_ids" {
  type        = list(string)
  description = "Security group IDs for OpenSearch VPC configuration"
}

variable "kms_key_arn" {
  type        = string
  description = "KMS Key ARN for data encryption at rest"
}

variable "instance_type" {
  type        = string
  default     = "t3.medium.search"
  description = "OpenSearch instance type"
}

variable "instance_count" {
  type        = number
  default     = 2
  description = "Number of search instances in the domain cluster"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Resource tags"
}
