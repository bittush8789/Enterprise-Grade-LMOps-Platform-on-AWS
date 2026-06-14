variable "aws_region" {
  type        = string
  default     = "us-east-1"
  description = "Target AWS Region"
}

variable "environment" {
  type        = string
  default     = "dev"
  description = "Environment identifier"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "VPC CIDR block"
}

variable "availability_zones" {
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b", "us-east-1c"]
  description = "Target AWS Availability Zones"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  description = "VPC Public Subnet CIDRs"
}

variable "private_subnet_cidrs" {
  type        = list(string)
  default     = ["10.0.10.0/24", "10.0.11.0/24", "10.0.12.0/24"]
  description = "VPC Private Subnet CIDRs"
}

variable "gpu_instance_types" {
  type        = list(string)
  default     = ["g5.2xlarge"]
  description = "Instance types for EKS GPU pools"
}

variable "model_name" {
  type        = string
  default     = "meta-llama/Meta-Llama-3-8B-Instruct"
  description = "Default LLM model to serve"
}

variable "huggingface_token" {
  type        = string
  default     = ""
  sensitive   = true
  description = "Hugging Face Access Token"
}
