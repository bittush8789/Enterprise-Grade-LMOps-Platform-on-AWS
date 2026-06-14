resource "kubernetes_namespace" "kubeflow" {
  metadata {
    name = var.namespace
  }
}

resource "helm_release" "training_operator" {
  name       = "training-operator"
  repository = "https://kubeflow.github.io/manifests"
  chart      = "training-operator"
  version    = "1.7.0"
  namespace  = kubernetes_namespace.kubeflow.metadata[0].name

  set {
    name  = "deployment.replicas"
    value = "1"
  }
}
