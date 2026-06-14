variable "environment" {
  type        = string
  description = "Environment name"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID where security groups will be created"
}

variable "vpc_cidr" {
  type        = string
  description = "VPC CIDR block"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Resource tags"
}
