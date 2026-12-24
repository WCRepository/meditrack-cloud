# Adresse IP autorisee a administrer le serveur
variable "admin_cidr" {
  description = "Adresse IP autorisee pour administrer le serveur"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.admin_cidr)) && endswith(var.admin_cidr, "/32")
    error_message = "Une seule adresse IPv4 doit etre autorisee."
  }
}

# Recherche de l image Ubuntu Server
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "free-tier-eligible"
    values = ["true"]
  }
}

# Importation de la cle publique SSH
resource "aws_key_pair" "meditrack" {
  key_name   = "meditrack-ssh"
  public_key = file(pathexpand("~/.ssh/meditrack_ec2.pub"))
}

# Restriction des connexions SSH et HTTP
resource "aws_security_group" "web" {
  name        = "MediTrack-SG"
  description = "Acces SSH et HTTP limites"
  vpc_id      = aws_vpc.meditrack.id

  ingress {
    description = "SSH administration"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }

  ingress {
    description = "Test du serveur web"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "MediTrack-SG"
    Project = "MediTrack"
  }
}

# Creation du serveur EC2 avec stockage chiffre
resource "aws_instance" "web" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public.id
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.web.id]
  key_name                    = aws_key_pair.meditrack.key_name

  root_block_device {
    volume_size           = 8
    volume_type           = "gp3"
    encrypted             = true
    delete_on_termination = true
  }

  metadata_options {
    http_tokens = "required"
  }

  credit_specification {
    cpu_credits = "standard"
  }

  depends_on = [aws_route_table_association.public]

  tags = {
    Name    = "MediTrack-Web"
    Project = "MediTrack"
  }
}

# Affichage de l adresse IP publique du serveur
output "ec2_public_ip" {
  value = aws_instance.web.public_ip
}

# Affichage de l identifiant de l instance EC2
output "ec2_instance_id" {
  value = aws_instance.web.id
}
