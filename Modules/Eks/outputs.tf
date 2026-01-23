output "cluster_arn" {
  description = "Arn of the EKS Cluster"
  value = aws_eks_cluster.poc_cluster.arn
}

output "node_group_arn" {
  description = "Arn of the EKS Node Group"
  value = aws_eks_node_group.poc_node_group.arn
}