resource "kubernetes_namespace" "serving" {
  metadata {
    name = var.namespace
  }
}

resource "kubernetes_secret" "hf_token" {
  count = var.huggingface_token != "" ? 1 : 0
  metadata {
    name      = "huggingface-token-secret"
    namespace = kubernetes_namespace.serving.metadata[0].name
  }

  data = {
    HF_TOKEN = var.huggingface_token
  }
}

resource "kubernetes_deployment" "vllm" {
  metadata {
    name      = "vllm-serving"
    namespace = kubernetes_namespace.serving.metadata[0].name
    labels = {
      app = "vllm"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "vllm"
      }
    }

    template {
      metadata {
        labels = {
          app = "vllm"
        }
      }

      spec {
        # Toleration for EKS GPU node group taint
        toleration {
          key      = "nvidia.com/gpu"
          operator = "Equal"
          value    = "true"
          effect   = "NoSchedule"
        }

        node_selector = {
          "nvidia.com/gpu" = "true"
        }

        container {
          name  = "vllm-engine"
          image = "vllm/vllm-openai:latest"
          args = [
            "--model", var.model_name,
            "--port", "8000"
          ]

          port {
            container_port = 8000
          }

          dynamic "env" {
            for_each = var.huggingface_token != "" ? [1] : []
            content {
              name = "HF_TOKEN"
              value_from {
                secret_key_ref {
                  name = kubernetes_secret.hf_token[0].metadata[0].name
                  key  = "HF_TOKEN"
                }
              }
            }
          }

          resources {
            limits = {
              "nvidia.com/gpu" = "1"
              cpu              = "4"
              memory           = "16Gi"
            }
            requests = {
              "nvidia.com/gpu" = "1"
              cpu              = "2"
              memory           = "8Gi"
            }
          }

          volume_mount {
            name       = "cache-volume"
            mount_path = "/root/.cache/huggingface"
          }
        }

        volume {
          name = "cache-volume"
          empty_dir {}
        }
      }
    }
  }
}

resource "kubernetes_service" "vllm" {
  metadata {
    name      = "vllm-serving"
    namespace = kubernetes_namespace.serving.metadata[0].name
  }

  spec {
    selector = {
      app = "vllm"
    }

    port {
      port        = 80
      target_port = 8000
    }

    type = "ClusterIP"
  }
}
