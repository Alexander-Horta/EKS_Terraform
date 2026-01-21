output "vpc_id" {
  description = "VPC id"
  value = module.vpc.vpc_id
}

output "public_subnet_1" {
  description = "Public subnet 1 id"
  value = module.vpc.public_subnet_1
}

output "public_subnet_2" {
  description = "Public subnet 2 id"
  value = module.vpc.public_subnet_2
}

output "private_subnet_1" {
  description = "Private subnet 1 id"
  value = module.vpc.private_subnet_1
}

output "private_subnet_2" {
  description = "Private subnet 2 id"
  value = module.vpc.private_subnet_2
}

output "elb_subnet_1" {
  description = "Elb subnet 1 id"
  value = module.vpc.elb_subnet_1
}

output "elb_subnet_2" {
  description = "Elb subnet 2 id"
  value = module.vpc.elb_subnet_2
}