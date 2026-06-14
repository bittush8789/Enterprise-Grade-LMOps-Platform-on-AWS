output "endpoint" {
  value       = aws_opensearch_domain.vector_db.endpoint
  description = "Domain-specific endpoint for OpenSearch"
}

output "arn" {
  value       = aws_opensearch_domain.vector_db.arn
  description = "The ARN of the OpenSearch Domain"
}
