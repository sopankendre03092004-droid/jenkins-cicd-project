
variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami-id" {
  description = "AMI ID for the EC2 instance"
  type        = string
}