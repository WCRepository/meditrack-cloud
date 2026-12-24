# Creation du reseau prive MediTrack
resource "aws_vpc" "meditrack" {
  cidr_block           = "10.20.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name    = "MediTrack-VPC"
    Project = "MediTrack"
  }
}

# Creation du sous-reseau public
resource "aws_subnet" "public" {
  vpc_id     = aws_vpc.meditrack.id
  cidr_block = "10.20.1.0/24"

  tags = {
    Name    = "MediTrack-Public-Subnet"
    Project = "MediTrack"
  }
}

# Connexion du VPC a Internet
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.meditrack.id

  tags = {
    Name    = "MediTrack-IGW"
    Project = "MediTrack"
  }
}

# Configuration du routage vers Internet
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.meditrack.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    Name    = "MediTrack-Public-Route"
    Project = "MediTrack"
  }
}

# Association du sous-reseau a la table de routage
resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}
