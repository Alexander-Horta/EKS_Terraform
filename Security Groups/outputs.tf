output "elb_sg_id" {
  description = "ID of ELB security group"
  value = module.sg.elb_sg_id
}

output "eks_sg_id" {
  description = "ID of EKS security group"
  value = module.sg.eks_sg_id
}