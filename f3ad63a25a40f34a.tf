# Terraform configuration for a virtual machine
terraform {
  required_providers {
    # Example provider - this would depend on your cloud provider
    # For AWS, Azure, GCP, etc.
  }
}

# Example virtual machine resource (using AWS as an example)
resource "aws_instance" "example_vm" {
  ami           = "ami-0c55b159cbfafe1d0" # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"
  
  tags = {
    Name = "example-vm"
  }
  
  # Additional configuration as needed
  key_name        = var.key_name
  security_groups = var.security_groups
}

# Variables that would be defined elsewhere
variable "key_name" {
  description = "Name of the AWS key pair"
  type        = string
}

variable "security_groups" {
  description = "List of security group IDs for the VM"
  type        = list(string)
}

# Output the VM details
output "vm_public_ip" {
  description = "Public IP address of the VM"
  value       = aws_instance.example_vm.public_ip
}