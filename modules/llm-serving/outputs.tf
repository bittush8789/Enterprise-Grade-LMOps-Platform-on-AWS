output "service_url" {
  value       = "http://vllm-serving.${var.namespace}.svc.cluster.local:80"
  description = "Internal service URL for the vLLM model serving API"
}
