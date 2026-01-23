resource "aws_vpc" "vpc_1" {
  cidr_block = var.cidr_block
  enable_dns_support = true
  enable_dns_hostnames = true
  tags = {
    Name = "EKS_POC_VPC"
  }
}

resource "aws_subnet" "public_subnet_1" {
  vpc_id = aws_vpc.vpc_1.id
  cidr_block = cidrsubnet(var.cidr_block, 3, 0)
  availability_zone = "${data.aws_region.current_region.region}a"
  tags = {
    Name = "public_subnet_1"
  }
}

resource "aws_subnet" "public_subnet_2" {
  vpc_id = aws_vpc.vpc_1.id
  cidr_block = cidrsubnet(var.cidr_block, 3, 1)
  availability_zone = "${data.aws_region.current_region.region}b"
  tags = {
    Name = "public_subnet_2"
  }
}

resource "aws_subnet" "private_subnet_1" {
  vpc_id = aws_vpc.vpc_1.id
  cidr_block = cidrsubnet(var.cidr_block, 3, 2)
  availability_zone = "${data.aws_region.current_region.region}a"
  tags = {
    Name = "private_subnet_1"
  }
}

resource "aws_subnet" "private_subnet_2" {
  vpc_id = aws_vpc.vpc_1.id
  cidr_block = cidrsubnet(var.cidr_block, 3, 3)
  availability_zone = "${data.aws_region.current_region.region}b"
  tags = {
    Name = "private_subnet_2"
  }
}

resource "aws_subnet" "elb_subnet_1" {
  vpc_id = aws_vpc.vpc_1.id
  cidr_block = cidrsubnet(var.cidr_block, 3, 4)
  availability_zone = "${data.aws_region.current_region.region}a"
  tags = {
    Name = "elb_subnet_1"
  }
}

resource "aws_subnet" "elb_subnet_2" {
  vpc_id = aws_vpc.vpc_1.id
  cidr_block = cidrsubnet(var.cidr_block, 3, 5)
  availability_zone = "${data.aws_region.current_region.region}b"
  tags = {
    Name = "elb_subnet_2"
  }
}