resource "kubernetes_namespace" "vector_db" {
  metadata {
    name = var.namespace
  }
}

resource "helm_release" "qdrant" {
  name       = "qdrant"
  repository = "https://qdrant.to/helm"
  chart      = "qdrant"
  version    = "0.7.5"
  namespace  = kubernetes_namespace.vector_db.metadata[0].name

  set {
    name  = "replicaCount"
    value = "2"
  }

  set {
    name  = "qdrant.config.storage.performance.max_search_threads"
    value = "4"
  }
}
