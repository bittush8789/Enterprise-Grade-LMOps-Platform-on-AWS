output "eks_cluster_sg_id" {
  value       = aws_security_group.eks_cluster.id
  description = "Security Group ID of the EKS Cluster control plane"
}

output "eks_nodes_sg_id" {
  value       = aws_security_group.eks_nodes.id
  description = "Security Group ID of EKS worker nodes"
}

output "opensearch_sg_id" {
  value       = aws_security_group.opensearch.id
  description = "Security Group ID of OpenSearch Domain"
}
