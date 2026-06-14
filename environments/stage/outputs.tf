output "vpc_id" {
  value       = module.networking.vpc_id
  description = "The ID of the VPC"
}

output "eks_cluster_name" {
  value       = module.eks.cluster_name
  description = "The name of the EKS Cluster"
}

output "eks_endpoint" {
  value       = module.eks.cluster_endpoint
  description = "EKS control plane Endpoint URL"
}

output "ecr_repositories" {
  value       = module.ecr.repository_urls
  description = "Map of ECR repositories to URLs"
}

output "mlflow_url" {
  value       = module.mlflow.mlflow_url
  description = "MLflow tracking server URL"
}

output "kubeflow_url" {
  value       = module.kubeflow.kubeflow_url
  description = "Kubeflow training operator internal endpoint URL"
}

output "argocd_url" {
  value       = module.argocd.argocd_url
  description = "ArgoCD Web UI internal service URL"
}

output "grafana_url" {
  value       = module.monitoring.grafana_url
  description = "Grafana dashboard internal service URL"
}

output "opensearch_endpoint" {
  value       = module.opensearch.endpoint
  description = "Endpoint domain of OpenSearch Vector Index"
}
