output "airflow_url" {
  value       = "http://airflow-webserver.${var.namespace}.svc.cluster.local:8080"
  description = "Airflow webserver internal URL"
}
