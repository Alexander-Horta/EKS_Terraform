resource aws_internet_gateway "igw" {
  vpc_id = aws_vpc.vpc_1.id
  tags = {
    Name = "EKS-POC-IGW"
  }
}

resource aws_nat_gateway "nat" {
  availability_mode = "zonal"
  connectivity_type = "public"
  allocation_id = aws_eip.nat_eip.id
  subnet_id = aws_subnet.public_subnet_2.id
  tags = {
    Name = "EKS-POC-NAT"
  }
}

resource aws_eip "nat_eip" {
  depends_on = [
    aws_internet_gateway.igw
  ]
  domain = "vpc"
  tags = {
    Name = "EKS-POC-NAT-EIP"
  }
}