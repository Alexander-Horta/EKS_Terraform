module "eks" {
  source = "../modules/Eks"
  vpc_id = var.vpc_id
  eks_cluster_role = var.eks_cluster_role
  eks_node_role = var.eks_node_role
  eks_subnet_1 = var.eks_subnet_1
  eks_subnet_2 = var.eks_subnet_2
  node_security_group = var.node_security_group
  instance_type = var.instance_type
}