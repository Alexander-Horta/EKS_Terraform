#Role Assumed by the EKS Cluster to manage the cluster
resource aws_iam_role "eks_cluster_role" {
  name = "EKS_POC_Cluster_Role"
  force_detach_policies = true
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "eks.amazonaws.com"
        }
      },
    ]
  })
}

resource aws_iam_role_policy_attachment "eks_cluster_role_policy" {
  role = aws_iam_role.eks_cluster_role.name
  policy_arn = var.eks_cluster_policy
}

#Role Assumed by the EKS Nodes
resource aws_iam_role "eks_node_role" {
  name = "EKS_POC_Node_Role"
  force_detach_policies = true
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })
}

resource aws_iam_role_policy_attachment "eks_node_role_policy" {
  role = aws_iam_role.eks_node_role.name
  policy_arn = var.eks_node_policy
}

resource aws_iam_role_policy_attachment "eks_node_cni_policy" {
  role = aws_iam_role.eks_node_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
}

resource aws_iam_role_policy_attachment "eks_node_ecr_policy" {
  role = aws_iam_role.eks_node_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
}

resource aws_iam_role_policy_attachment "eks_node_ssm_policy" {
  role = aws_iam_role.eks_node_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}