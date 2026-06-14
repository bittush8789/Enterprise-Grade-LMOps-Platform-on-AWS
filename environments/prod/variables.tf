variable "aws_region" {
  type        = string
  default     = "us-east-1"
  description = "Target AWS Region"
}

variable "environment" {
  type        = string
  default     = "prod"
  description = "Environment identifier"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.2.0.0/16"
  description = "VPC CIDR block"
}

variable "availability_zones" {
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b", "us-east-1c"]
  description = "Target AWS Availability Zones"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  default     = ["10.2.1.0/24", "10.2.2.0/24", "10.2.3.0/24"]
  description = "VPC Public Subnet CIDRs"
}

variable "private_subnet_cidrs" {
  type        = list(string)
  default     = ["10.2.10.0/24", "10.2.11.0/24", "10.2.12.0/24"]
  description = "VPC Private Subnet CIDRs"
}

variable "gpu_instance_types" {
  type        = list(string)
  default     = ["g5.12xlarge", "p4d.24xlarge"]
  description = "Instance types for EKS GPU pools (FAANG production-grade)"
}

variable "model_name" {
  type        = string
  default     = "meta-llama/Meta-Llama-3-70B-Instruct"
  description = "Default high-capacity LLM model to serve"
}

variable "huggingface_token" {
  type        = string
  default     = ""
  sensitive   = true
  description = "Hugging Face Access Token"
}
