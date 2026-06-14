resource "kubernetes_namespace" "airflow" {
  metadata {
    name = var.namespace
  }
}

resource "helm_release" "airflow" {
  name       = "airflow"
  repository = "https://airflow.apache.org"
  chart      = "airflow"
  version    = "1.13.0"
  namespace  = kubernetes_namespace.airflow.metadata[0].name

  set {
    name  = "executor"
    value = "KubernetesExecutor"
  }

  set {
    name  = "webserver.defaultUser.username"
    value = "admin"
  }

  set {
    name  = "webserver.defaultUser.password"
    value = "admin123"
  }
}
