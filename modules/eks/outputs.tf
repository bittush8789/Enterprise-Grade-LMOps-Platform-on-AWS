output "cluster_name" {
  value       = aws_eks_cluster.main.name
  description = "EKS Cluster Name"
}

output "cluster_endpoint" {
  value       = aws_eks_cluster.main.endpoint
  description = "EKS Control Plane Endpoint URL"
}

output "cluster_certificate_authority_data" {
  value       = aws_eks_cluster.main.certificate_authority[0].data
  description = "EKS CA Data"
}

output "oidc_provider_url" {
  value       = replace(aws_iam_openid_connect_provider.eks.url, "https://", "")
  description = "OIDC Provider URL for IAM IRSA bindings"
}

output "oidc_provider_arn" {
  value       = aws_iam_openid_connect_provider.eks.arn
  description = "OIDC Provider ARN for IAM IRSA bindings"
}
