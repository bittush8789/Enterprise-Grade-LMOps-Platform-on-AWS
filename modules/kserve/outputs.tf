output "kserve_release_name" {
  value       = helm_release.kserve.name
  description = "The Helm release name of KServe"
}

output "namespace" {
  value       = kubernetes_namespace.kserve.metadata[0].name
  description = "The namespace KServe is deployed to"
}
