# Terraform configuration for a virtual machine
terraform {
  required_providers {
    # Example provider - could be aws, azurerm, google, etc.
    # This is just a template - you'll need to specify the actual provider
  }
}

# Virtual Machine resource (example using AWS)
resource "aws_instance" "example_vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI
  instance_type = "t2.micro"
  
  tags = {
    Name = "example-vm"
  }
}