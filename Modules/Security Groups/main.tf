#Elb security group designed to accept http/https traffic from open internet
resource aws_security_group "elb_security_group" {
  name = "EKS_POC_ELB_SG"
  vpc_id = var.vpc_id
}

resource aws_vpc_security_group_ingress_rule "elb_http_ingress_rule" {
  cidr_ipv4 = "0.0.0.0/0"
  ip_protocol = "tcp"
  from_port = 80
  to_port = 80
  security_group_id = aws_security_group.elb_security_group.id
}

resource aws_vpc_security_group_ingress_rule "elb_https_ingress_rule" {
  cidr_ipv4 = "0.0.0.0/0"
  ip_protocol = "tcp"
  from_port = 443
  to_port = 443
  security_group_id = aws_security_group.elb_security_group.id
}

#Eks security group designed to accept http/https traffic from the elb security group
resource aws_security_group "eks_security_group" {
  name = "EKS_POC_EKS_SG"
  vpc_id = var.vpc_id
}

resource aws_vpc_security_group_ingress_rule "eks_http_ingress_rule" {
  referenced_security_group_id = aws_security_group.elb_security_group.id
  ip_protocol = "tcp"
  from_port = 80
  to_port = 80
  security_group_id = aws_security_group.eks_security_group.id
}

resource aws_vpc_security_group_ingress_rule "eks_https_ingress_rule" {
  referenced_security_group_id = aws_security_group.elb_security_group.id
  ip_protocol = "tcp"
  from_port = 443
  to_port = 443
  security_group_id = aws_security_group.eks_security_group.id
}

resource aws_vpc_security_group_ingress_rule "eks_self_ingress_rule" {
  referenced_security_group_id = aws_security_group.eks_security_group.id
  ip_protocol = -1
  security_group_id = aws_security_group.eks_security_group.id
}

resource aws_vpc_security_group_egress_rule "eks_self_egress_rule" {
  referenced_security_group_id = aws_security_group.eks_security_group.id
  ip_protocol = -1
  security_group_id = aws_security_group.eks_security_group.id
}