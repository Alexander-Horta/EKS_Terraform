variable eks_cluster_policy {
  default = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
}

variable eks_node_policy {
  default = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
}