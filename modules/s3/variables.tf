variable "environment" {
  type        = string
  description = "Environment name"
}

variable "kms_key_arn" {
  type        = string
  description = "KMS Key ARN used to encrypt the S3 buckets"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Resource tags"
}
