#Declare public route table, its route, and subnet associations
resource aws_route_table "public_route_table" {
  vpc_id = aws_vpc.vpc_1.id
  tags = {
    Name = "eks_poc_public_route_table"
  }
}

resource aws_route "public_route_table_igw_route" {
  route_table_id = aws_route_table.public_route_table.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id = aws_internet_gateway.igw.id
}

resource aws_route_table_association "public_route_table_association_1" {
  route_table_id = aws_route_table.public_route_table.id
  subnet_id = aws_subnet.public_subnet_1.id
}

resource aws_route_table_association "public_route_table_association_2" {
  route_table_id = aws_route_table.public_route_table.id
  subnet_id = aws_subnet.public_subnet_2.id
}

#Declare private route table, its route, and subnet associations
resource aws_route_table "private_route_table" {
  vpc_id = aws_vpc.vpc_1.id
  tags = {
    Name = "eks_poc_private_route_table"
  }
}

resource aws_route "private_route_table_nat_route" {
  route_table_id = aws_route_table.private_route_table.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id = aws_nat_gateway.nat.id
}

resource aws_route_table_association "private_route_table_association_1" {
  route_table_id = aws_route_table.private_route_table.id
  subnet_id = aws_subnet.private_subnet_1.id
}

resource aws_route_table_association "private_route_table_association_2" {
  route_table_id = aws_route_table.private_route_table.id
  subnet_id = aws_subnet.private_subnet_2.id
}

#Declare elb route table, its route, and subnet associations
resource aws_route_table "elb_route_table" {
  vpc_id = aws_vpc.vpc_1.id
  tags = {
    Name = "eks_poc_elb_route_table"
  }
}

resource aws_route "elb_route_table_igw_route" {
  route_table_id = aws_route_table.elb_route_table.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id = aws_internet_gateway.igw.id
}

resource aws_route_table_association "elb_route_table_association_1" {
  route_table_id = aws_route_table.elb_route_table.id
  subnet_id = aws_subnet.elb_subnet_1.id
}

resource aws_route_table_association "elb_route_table_association_2" {
  route_table_id = aws_route_table.elb_route_table.id
  subnet_id = aws_subnet.elb_subnet_2.id
}