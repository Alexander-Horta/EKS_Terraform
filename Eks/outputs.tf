output "cluster_arn" {
  description = "Arn of the EKS Cluster"
  value = module.eks.cluster_arn
}

output "node_group_arn" {
  description = "Arn of the EKS Node Group"
  value = module.eks.node_group_arn
}

output "certificate_authority" {
  description = "Certificate Authority for the EKS Cluster, used to connect to it"
  value = module.eks.certificate_authority
}

output "eks_host" {
  description = "EKS cluster host"
  value = module.eks.eks_host
}