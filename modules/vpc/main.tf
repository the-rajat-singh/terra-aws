#creating VPC

resource "aws_vpc" "newvpc" {
  cidr_block       = var.vpc_range
  instance_tenancy = "default"

  tags = {
    Name = var.vpc_name
  }
}


#creating subnets

resource "aws_subnet" "pub_sn" {
  vpc_id            = aws_vpc.newvpc.id
  cidr_block        = var.subnet_pub_range
  availability_zone = var.avail_zone_pub_sn

  tags = {
    Name = var.public_subnet_name
  }
}

resource "aws_subnet" "pub_sn2" {
  vpc_id            = aws_vpc.newvpc.id
  cidr_block        = var.subnet2_pub_range
  availability_zone = var.avail_zone_pub_sn2

  tags = {
    Name = var.public_subnet2_name
  }
}


resource "aws_subnet" "pri_sn" {
  vpc_id            = aws_vpc.newvpc.id
  cidr_block        = var.subnet_pvt_range
  availability_zone = var.avail_zone_pvt_sn

  tags = {
    Name = var.private_subnet_name
  }
}


#creating Internet gateway

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.newvpc.id

  tags = {
    Name = var.internate_gateway_name
  }
}

#creating NAT gateway

resource "aws_nat_gateway" "ngw" {
  allocation_id = aws_eip.lb.id
  subnet_id     = aws_subnet.pub_sn.id

  tags = {
    Name = var.nat_gateway_name
  }
}

resource "aws_eip" "lb" {
}

#creating Routetables

resource "aws_route_table" "pub_rt" {
  vpc_id = aws_vpc.newvpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }


  tags = {
    Name = var.igw_route_table_name
  }
}





resource "aws_route_table" "pri_rt" {
  vpc_id = aws_vpc.newvpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.ngw.id
  }

  tags = {
    Name = var.nat_route_table_name
  }
}

#subnet assciation

resource "aws_route_table_association" "pb1" {
  subnet_id      = aws_subnet.pub_sn.id
  route_table_id = aws_route_table.pub_rt.id
}

resource "aws_route_table_association" "pri" {
  subnet_id      = aws_subnet.pri_sn.id
  route_table_id = aws_route_table.pri_rt.id
}
resource "aws_route_table_association" "pb2" {
  subnet_id      = aws_subnet.pub_sn2.id
  route_table_id = aws_route_table.pub_rt.id
}
