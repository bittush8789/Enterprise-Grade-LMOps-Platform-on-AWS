output "argocd_url" {
  value       = "http://argocd-server.${var.namespace}.svc.cluster.local:80"
  description = "ArgoCD internal service URL"
}
