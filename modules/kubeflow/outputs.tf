output "kubeflow_url" {
  value       = "http://training-operator.${var.namespace}.svc.cluster.local:80"
  description = "Kubeflow Training Operator dashboard/endpoint internal URL"
}
