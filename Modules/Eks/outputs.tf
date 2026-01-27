output "cluster_arn" {
  description = "Arn of the EKS Cluster"
  value = aws_eks_cluster.poc_cluster.arn
}

output "node_group_arn" {
  description = "Arn of the EKS Node Group"
  value = aws_eks_node_group.poc_node_group.arn
}

output "certificate_authority" {
  description = "Certificate Authority for the EKS Cluster, used to connect to it"
  value = base64decode(aws_eks_cluster.poc_cluster.certificate_authority[0].data)
}

output "eks_host" {
  description = "EKS cluster host"
  value = aws_eks_cluster.poc_cluster.endpoint
}