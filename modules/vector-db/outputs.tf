output "vector_db_url" {
  value       = "http://qdrant.${var.namespace}.svc.cluster.local:6333"
  description = "Internal service URL of Qdrant vector database"
}
