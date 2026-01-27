#Setup oidc provider
data "tls_certificate" "eks" {
  url = aws_eks_cluster.poc_cluster.identity[0].oidc[0].issuer
}

resource "aws_iam_openid_connect_provider" "eks_oidc_provider" {
  client_id_list = ["sts.amazonaws.com"]
  thumbprint_list = [data.tls_certificate.eks.certificates[0].sha1_fingerprint]
  url = aws_eks_cluster.poc_cluster.identity[0].oidc[0].issuer
}

#Create IAM service role
data "aws_iam_policy_document" "csi_trust" {
  statement {
    actions = ["sts:AssumeRoleWithWebIdentity"]
    effect = "Allow"
    condition {
      test = "StringEquals"
      variable = "${replace(aws_iam_openid_connect_provider.eks_oidc_provider.url, "https://", "")}:sub"
      values = ["system:serviceaccount:kube-system:ebs-csi-controller-sa"]
    }
    principals {
      identifiers = [aws_iam_openid_connect_provider.eks_oidc_provider.arn]
      type = "Federated"
    }
  }
}

resource "aws_iam_role" "eks_ebs_csi_driver" {
  assume_role_policy = data.aws_iam_policy_document.csi_trust.json
  name = "eks_ebs_csi_driver_role"
}

resource "aws_iam_role_policy_attachment" "eks_ebs_csi_driver_attachment" {
  role = aws_iam_role.eks_ebs_csi_driver.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy"
}

#Install ebs csi addon to allow eks to manage ebs volumes for persistent volume claims
resource "aws_eks_addon" "ebs_csi_addon" {
  cluster_name = aws_eks_cluster.poc_cluster.name
  addon_name = "aws-ebs-csi-driver"
  addon_version = "v1.54.0-eksbuild.1"
  service_account_role_arn = aws_iam_role.eks_ebs_csi_driver.arn
}

