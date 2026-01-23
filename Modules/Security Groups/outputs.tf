output "elb_sg_id" {
  description = "ID of ELB security group"
  value = aws_security_group.elb_security_group.id
}

output "eks_sg_id" {
  description = "ID of EKS security group"
  value = aws_security_group.eks_security_group.id
}