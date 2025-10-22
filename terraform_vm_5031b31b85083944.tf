# Terraform configuration for a virtual machine
terraform {
  required_providers {
    # Example using a common provider like AWS
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Example virtual machine resource (AWS EC2 instance)
resource "aws_instance" "example_vm" {
  ami           = "ami-0c02fb55956c7d316" # Amazon Linux 2 AMI
  instance_type = "t2.micro"
  
  tags = {
    Name = "example-vm"
  }
}