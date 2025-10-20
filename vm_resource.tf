# Terraform configuration for a virtual machine
terraform {
  required_providers {
    # Example provider - in real usage you'd specify your cloud provider
    # such as aws, azure, google, etc.
  }
}

# Example virtual machine resource (using null_resource as a placeholder)
# In real usage, this would be something like aws_instance, azurerm_virtual_machine, etc.
resource "null_resource" "virtual_machine" {
  # This is a placeholder - actual VM configuration would depend on your cloud provider
  triggers = {
    name = "example-vm"
  }
  
  # Provisioning scripts would go here
  provisioner "local-exec" {
    command = "echo 'Provisioning virtual machine...'"
  }
}

# Output the VM details
output "vm_name" {
  value = null_resource.virtual_machine.id
  description = "The ID of the virtual machine"
}