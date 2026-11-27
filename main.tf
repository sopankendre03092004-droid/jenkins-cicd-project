resource "aws_instance" "app_server" {
  // ami           = "ami-0087d113babc82cbe"
  ami           = var.ami_id
  instance_type = "t3.micro"

  associate_public_ip_address = true

  tags = {
    Name        = "Terraform-EC2"
    Environment = "Dev"
    ManagedBy   = "Terraform"

  } 
}

