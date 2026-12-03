
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-2"
}

# 7. EC2 Instance
resource "aws_instance" "app_server" {
  ami                         = "ami-07300d93018670078"
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.web.id]
  key_name                    = "s1"
  associate_public_ip_address = true

  tags = {
    Name = "terraform-app-server"
  }
}