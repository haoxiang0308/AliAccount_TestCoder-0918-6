resource "aws_instance" "random_vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI
  instance_type = "t2.micro"
  
  tags = {
    Name = "random-vm"
  }
}

# Output the public IP of the VM
output "vm_public_ip" {
  value = aws_instance.random_vm.public_ip
}
