output "grafana_url" {
  value       = "http://prometheus-community-grafana.${var.namespace}.svc.cluster.local:80"
  description = "Grafana dashboard service internal URL"
}
