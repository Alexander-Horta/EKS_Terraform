variable "vpc_id" {}

variable "eks_cluster_role" {}

variable "eks_node_role" {}

variable "eks_subnet_1" {}

variable "eks_subnet_2" {}

variable "instance_type" {
  default = "t3.medium"
}

variable "node_security_group" {}