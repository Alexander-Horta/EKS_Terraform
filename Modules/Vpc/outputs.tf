output "vpc_id" {
  description = "VPC id"
  value = aws_vpc.vpc_1.id
}

output "public_subnet_1" {
  description = "Public subnet 1 id"
  value = aws_subnet.public_subnet_1.id
}

output "public_subnet_2" {
  description = "Public subnet 2 id"
  value = aws_subnet.public_subnet_2.id
}

output "private_subnet_1" {
  description = "Private subnet 1 id"
  value = aws_subnet.private_subnet_1.id
}

output "private_subnet_2" {
  description = "Private subnet 2 id"
  value = aws_subnet.private_subnet_2.id
}

output "elb_subnet_1" {
  description = "Elb subnet 1 id"
  value = aws_subnet.elb_subnet_1.id
}

output "elb_subnet_2" {
  description = "Elb subnet 2 id"
  value = aws_subnet.elb_subnet_2.id
}