#Cluster Definition
resource aws_eks_cluster "poc_cluster" {
  name = "EKS_POC_Cluster"
  role_arn = var.eks_cluster_role
  vpc_config {
    endpoint_private_access = false
    endpoint_public_access = true

    subnet_ids = [
      var.eks_subnet_1,
      var.eks_subnet_2
    ]

    security_group_ids = [
      var.node_security_group
    ]
   }
  access_config {
    authentication_mode = "API"
    bootstrap_cluster_creator_admin_permissions = true
  }
  storage_config {
    block_storage {
      enabled = true
    }
  }
  compute_config {
    enabled = true
  }
  kubernetes_network_config {
    elastic_load_balancing {
      enabled = true
    }
  }
}

#Node Group Definition
resource aws_eks_node_group "poc_node_group" {
  node_group_name = "EKS_POC_Node_Group"
  cluster_name = aws_eks_cluster.poc_cluster.name
  node_role_arn = var.eks_node_role
  subnet_ids = [
    var.eks_subnet_1,
    var.eks_subnet_2
  ]

  capacity_type = "ON_DEMAND"
  instance_types = [var.instance_type]

  scaling_config {
    desired_size = 1
    max_size = 4
    min_size = 0
  }

  update_config {
    max_unavailable = 1
  }

  labels = {
    role = "general"
  }

  lifecycle {
    ignore_changes = [scaling_config[0].desired_size]
  }

}

