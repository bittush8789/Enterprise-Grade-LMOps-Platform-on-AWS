output "datalake_bucket_id" {
  value       = aws_s3_bucket.data_lake.id
  description = "The name of the LMOps data lake bucket"
}

output "datalake_bucket_arn" {
  value       = aws_s3_bucket.data_lake.arn
  description = "The ARN of the LMOps data lake bucket"
}

output "mlflow_bucket_id" {
  value       = aws_s3_bucket.mlflow_models.id
  description = "The name of the MLflow models bucket"
}

output "mlflow_bucket_arn" {
  value       = aws_s3_bucket.mlflow_models.arn
  description = "The ARN of the MLflow models bucket"
}
