resource "null_resource" "virtual_machine" {
  # This is a placeholder resource to represent a virtual machine
  triggers = {
    always_run = "${timestamp()}"
  }
}