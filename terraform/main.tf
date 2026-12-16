data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

resource "aws_vpc" "rent_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true

  tags = {
    Name = "Rent-a-Vehicle-VPC"
  }
}

resource "aws_subnet" "rent_subnet" {
  vpc_id                          = aws_vpc.rent_vpc.id
  cidr_block                      = "10.0.0.0/24"
  availability_zone               = data.aws_availability_zones.available.name[0]
  map_customer_owned_ip_on_launch = true

  tags = {
    Name = "Rent-a-Vehicle-Public-Subnet"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.rent_vpc.id
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.rent_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
}

resource "aws_route_table_association" "public_assoc" {
  subnet_id      = aws_subnet.rent_subnet.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_security_group" "rent_sg" {
  name   = "rent-a-vehicle-sg"
  vpc_id = aws_vpc.rent_vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "rent_server" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.rent_subnet.id
  vpc_security_group_ids      = [aws_security_group.rent_sg.id]
  key_name                    = var.key_name
  associate_public_ip_address = true

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  tags = {
    Name = "Rent-a-Vehicle-Server"
  }
}
