output "key_arn" {
  value       = aws_kms_key.lmops.arn
  description = "The ARN of the KMS Key"
}

output "key_id" {
  value       = aws_kms_key.lmops.key_id
  description = "The ID of the KMS Key"
}
