
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

# Find the default AWS VPC
data "aws_vpc" "default" {
  default = true
}

# Find the latest Ubuntu 24.04 AMI
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Register our SSH public key with AWS
resource "aws_key_pair" "autoinfra_key" {
  key_name   = "autoinfra-key"
  public_key = file(pathexpand("~/.ssh/autoinfra-key.pub"))
}

# Create a restricted security group
resource "aws_security_group" "autoinfra_sg" {
  name        = "autoinfra-security-group"
  description = "Secure access for AutoInfra web server"
  vpc_id      = data.aws_vpc.default.id

  # SSH access only from our current public IP
  ingress {
    description = "SSH from my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }

  # Allow website traffic
  ingress {
    description = "HTTP website access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  # Allow Nagios ping monitoring from our current public IP
  ingress {
    description = "Nagios ping monitoring"
    from_port   = -1
    to_port     = -1
    protocol    = "icmp"
    cidr_blocks = [var.admin_cidr]
  }
  # Allow outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "AutoInfra-Security-Group"
    Project = "AutoInfra"
  }
}

# Create the EC2 web server
resource "aws_instance" "autoinfra_server" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = "t3.micro"
  key_name               = aws_key_pair.autoinfra_key.key_name
  vpc_security_group_ids = [aws_security_group.autoinfra_sg.id]

  tags = {
    Name        = "AutoInfra-WebServer"
    Project     = "AutoInfra"
    Environment = "Development"
  }
}

output "instance_public_ip" {
  description = "Public IP of AutoInfra web server"
  value       = aws_instance.autoinfra_server.public_ip
}

output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.autoinfra_server.id
}

variable "admin_cidr" {
  description = "Public IP CIDR allowed to access SSH and Nagios ICMP monitoring"
  type        = string
}
