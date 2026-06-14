variable "environment" {
  type        = string
  description = "Environment name"
}

variable "namespace" {
  type        = string
  default     = "llm-serving"
  description = "Kubernetes namespace for model serving"
}

variable "model_name" {
  type        = string
  default     = "meta-llama/Meta-Llama-3-8B-Instruct"
  description = "The Hugging Face model repository name or path to mount"
}

variable "huggingface_token" {
  type        = string
  default     = ""
  sensitive   = true
  description = "Token for Hugging Face to download gated models like Llama"
}
