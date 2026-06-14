variable "environment" {
  type        = string
  description = "Environment name (dev, stage, prod)"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the VPC"
}

variable "availability_zones" {
  type        = list(string)
  description = "List of Availability Zones to deploy subnets in"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "CIDR blocks for the 3 public subnets"
}

variable "private_subnet_cidrs" {
  type        = list(string)
  description = "CIDR blocks for the 3 private subnets"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Common tags to apply to all network resources"
}
