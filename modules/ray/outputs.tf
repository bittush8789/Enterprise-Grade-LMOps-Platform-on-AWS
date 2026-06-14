output "kuberay_operator_release_name" {
  value       = helm_release.kuberay_operator.name
  description = "The Helm release name of the KubeRay Operator"
}

output "namespace" {
  value       = kubernetes_namespace.ray.metadata[0].name
  description = "The namespace Ray is deployed to"
}
