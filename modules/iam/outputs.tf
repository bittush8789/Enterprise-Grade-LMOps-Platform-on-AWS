output "eks_cluster_role_arn" {
  value       = aws_iam_role.eks_cluster.arn
  description = "ARN of the EKS Cluster IAM Role"
}

output "eks_node_role_arn" {
  value       = aws_iam_role.eks_nodes.arn
  description = "ARN of the EKS Node IAM Role"
}

output "cluster_autoscaler_role_arn" {
  value       = length(aws_iam_role.cluster_autoscaler) > 0 ? aws_iam_role.cluster_autoscaler[0].arn : ""
  description = "ARN of the Cluster Autoscaler IAM Role"
}

output "s3_access_role_arn" {
  value       = length(aws_iam_role.s3_access) > 0 ? aws_iam_role.s3_access[0].arn : ""
  description = "ARN of the S3 Access IAM Role"
}
