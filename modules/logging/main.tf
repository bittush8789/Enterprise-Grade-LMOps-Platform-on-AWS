resource "kubernetes_namespace" "logging" {
  metadata {
    name = var.namespace
  }
}

resource "helm_release" "loki" {
  name       = "loki"
  repository = "https://grafana.github.io/helm-charts"
  chart      = "loki"
  version    = "5.43.3"
  namespace  = kubernetes_namespace.logging.metadata[0].name

  set {
    name  = "loki.auth_enabled"
    value = "false"
  }
}

resource "helm_release" "promtail" {
  name       = "promtail"
  repository = "https://grafana.github.io/helm-charts"
  chart      = "promtail"
  version    = "6.15.5"
  namespace  = kubernetes_namespace.logging.metadata[0].name

  set {
    name  = "config.clients[0].url"
    value = "http://loki-gateway.${var.namespace}.svc.cluster.local/loki/api/v1/push"
  }

  depends_on = [helm_release.loki]
}
