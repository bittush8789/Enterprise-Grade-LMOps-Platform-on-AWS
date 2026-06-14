resource "kubernetes_namespace" "kserve" {
  metadata {
    name = var.namespace
  }
}

resource "helm_release" "kserve_crd" {
  name       = "kserve-crd"
  repository = "https://kserve.github.io/charts"
  chart      = "kserve-crd"
  version    = "0.12.0"
  namespace  = kubernetes_namespace.kserve.metadata[0].name
}

resource "helm_release" "kserve" {
  name       = "kserve"
  repository = "https://kserve.github.io/charts"
  chart      = "kserve"
  version    = "0.12.0"
  namespace  = kubernetes_namespace.kserve.metadata[0].name

  depends_on = [helm_release.kserve_crd]
}
