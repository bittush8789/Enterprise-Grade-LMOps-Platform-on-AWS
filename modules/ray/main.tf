resource "kubernetes_namespace" "ray" {
  metadata {
    name = var.namespace
  }
}

resource "helm_release" "kuberay_operator" {
  name       = "kuberay-operator"
  repository = "https://ray-project.github.io/kuberay-helm/"
  chart      = "kuberay-operator"
  version    = "1.1.0"
  namespace  = kubernetes_namespace.ray.metadata[0].name
}
