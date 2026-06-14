variable "environment" {
  type        = string
  description = "Environment name"
}

variable "repo_names" {
  type        = list(string)
  default     = ["vllm-serving", "llm-training", "ray-custom", "mlflow-custom"]
  description = "List of ECR repository names to create"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Resource tags"
}
