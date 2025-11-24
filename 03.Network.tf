#VPC for network
resource "aws_vpc" "my_vpc" {
  cidr_block = var.aws_vpc_range
  tags = {
    "Name" = "VPC-01"
    "Env"  = "Lab_Env_01"
  }
}

#To fetch the availability on that region
data "aws_availability_zones" "available" {
  state = "available"
}

#Public subnet 01
resource "aws_subnet" "my_public_subnet_01" {
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = var.aws_public_subnet_01
  map_public_ip_on_launch = true
  availability_zone       = data.aws_availability_zones.available.names[0]
  tags = {
    "Name" = "Public_Subnet_01"
  }
}

#public subent 02
resource "aws_subnet" "my_public_subnet_02" {
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = var.aws_public_subnet_02
  map_public_ip_on_launch = true
  availability_zone       = data.aws_availability_zones.available.names[1]
  tags = {
    Name = "Public_Subnet_02"
  }
}

#Private subnet 01
resource "aws_subnet" "my_private_subnet_01" {
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = var.aws_public_subnet_01
  map_public_ip_on_launch = false
  availability_zone       = data.aws_availability_zones.available.names[0]
  tags = {
    "Name" = "Private_Subnet_01"
  }
}

# Internet gateway
resource "aws_internet_gateway" "my_IGW" {
  vpc_id = aws_vpc.my_vpc.id
}

#Route table 
resource "aws_route_table" "RT" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    "Name" = "My_Route_Table_01"
  }
}

#Route for IGW
resource "aws_route" "my_route" {
  route_table_id         = aws_route_table.RT.id
  gateway_id             = aws_internet_gateway.my_IGW.id
  destination_cidr_block = "0.0.0.0/0"
}

#assocating multiple public subnets to route table
locals {
  public_subnets = {
    subnet01 = aws_subnet.my_public_subnet_01.id
    subnet02 = aws_subnet.my_public_subnet_02.id
  }
}

#Associate the public subnet to route table
resource "aws_route_table_association" "associcate_public_subnet" {
  for_each       = local.public_subnets
  route_table_id = aws_route_table.RT.id
  subnet_id      = each.value
}

#Security group 01
resource "aws_security_group" "my_sg_01" {
  name   = "Security_Group_01"
  vpc_id = aws_vpc.my_vpc.id
  ingress {
    description = "allow port 22"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    description = "allow all port"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    "Name" = "Security_Group_01"
  }
}

#Security group 01
resource "aws_security_group" "my_sg_02" {
  name   = "Security_Group_02"
  vpc_id = aws_vpc.my_vpc.id
  ingress {
    description = "allow port 80"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    description = "allow all port"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    "Name" = "Security_Group_02"
  }
}
