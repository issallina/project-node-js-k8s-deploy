resource "kubernetes_namespace" "app" {
  metadata {
    name = "three-tier-app"
  }
}

resource "helm_release" "mysql" {
  name       = "mysql"
  chart      = "${path.module}/charts/mysql"
  namespace  = kubernetes_namespace.app.metadata[0].name
  wait       = true
  timeout    = 300
}

resource "helm_release" "api" {
  name       = "api"
  chart      = "${path.module}/charts/api"
  namespace  = kubernetes_namespace.app.metadata[0].name
  wait       = true
  timeout    = 300

  depends_on = [helm_release.mysql]
}

resource "helm_release" "web" {
  name       = "web"
  chart      = "${path.module}/charts/web"
  namespace  = kubernetes_namespace.app.metadata[0].name
  wait       = true
  timeout    = 300

  depends_on = [helm_release.api]
}
