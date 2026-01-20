output "eks_cluster_role" {
  description = "Role to be assumed by the EKS cluster."
  value = aws_iam_role.eks_cluster_role.arn
}

output "eks_node_role" {
  description = "Role to be assumed by the EKS node ec2 instances."
  value = aws_iam_role.eks_node_role.arn
}