output "cluster_arn" {
  description = "Arn of the EKS Cluster"
  value = module.eks.cluster_arn
}

output "node_group_arn" {
  description = "Arn of the EKS Node Group"
  value = module.eks.node_group_arn
}