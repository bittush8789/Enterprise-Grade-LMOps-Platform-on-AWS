resource "kubernetes_namespace" "mlflow" {
  metadata {
    name = var.namespace
  }
}

resource "kubernetes_service_account" "mlflow" {
  metadata {
    name      = "mlflow-sa"
    namespace = kubernetes_namespace.mlflow.metadata[0].name
    annotations = {
      "eks.amazonaws.com/role-arn" = var.s3_access_role_arn
    }
  }
}

resource "kubernetes_deployment" "mlflow" {
  metadata {
    name      = "mlflow"
    namespace = kubernetes_namespace.mlflow.metadata[0].name
    labels = {
      app = "mlflow"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "mlflow"
      }
    }

    template {
      metadata {
        labels = {
          app = "mlflow"
        }
      }

      spec {
        service_account_name = kubernetes_service_account.mlflow.metadata[0].name

        container {
          name  = "mlflow-tracking-server"
          image = "ghcr.io/mlflow/mlflow:v2.12.1"
          args = [
            "mlflow",
            "server",
            "--host",
            "0.0.0.0",
            "--port",
            "5000",
            "--default-artifact-root",
            "s3://${var.s3_bucket_id}/artifacts",
            "--backend-store-uri",
            "sqlite:///mlflow.db"
          ]

          port {
            container_port = 5000
          }

          resources {
            limits = {
              cpu    = "1"
              memory = "2Gi"
            }
            requests = {
              cpu    = "500m"
              memory = "1Gi"
            }
          }
        }
      }
    }
  }
}

resource "kubernetes_service" "mlflow" {
  metadata {
    name      = "mlflow"
    namespace = kubernetes_namespace.mlflow.metadata[0].name
  }

  spec {
    selector = {
      app = "mlflow"
    }

    port {
      port        = 80
      target_port = 5000
    }

    type = "ClusterIP"
  }
}
