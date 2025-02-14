#Cluster Autoscaler
resource "helm_release" "metrics-server" {
  depends_on = [aws_eks_node_group.eks_ng_private]
  name       = "metrics-server"
  repository = "https://kubernetes-sigs.github.io/metrics-server"
  chart      = "metrics-server"
  version    = var.metrics_server_version
  namespace  = "kube-system"
}
