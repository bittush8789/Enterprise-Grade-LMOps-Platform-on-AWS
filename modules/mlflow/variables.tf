variable "environment" {
  type        = string
  description = "Environment name"
}

variable "namespace" {
  type        = string
  default     = "mlflow"
  description = "Kubernetes namespace for MLflow"
}

variable "s3_bucket_id" {
  type        = string
  description = "S3 bucket for MLflow artifacts"
}

variable "s3_access_role_arn" {
  type        = string
  description = "IAM Role ARN for MLflow to access S3"
}
