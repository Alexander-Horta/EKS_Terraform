output "eks_cluster_role" {
  description = "Role to be assumed by the EKS cluster."
  value = module.roles.eks_cluster_role
}

output "eks_node_role" {
  description = "Role to be assumed by the EKS node ec2 instances."
  value = module.roles.eks_node_role
}