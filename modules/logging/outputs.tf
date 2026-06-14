output "loki_url" {
  value       = "http://loki-gateway.${var.namespace}.svc.cluster.local:80"
  description = "Grafana Loki service internal URL"
}
