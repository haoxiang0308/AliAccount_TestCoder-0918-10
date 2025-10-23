# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example provider configuration (this would need to be adapted to your specific cloud provider)
    # For example, AWS, Azure, GCP, etc.
  }
}

# Example virtual machine resource (using a generic representation)
# This would need to be adapted to your specific cloud provider
resource "aws_instance" "example_vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"
  
  tags = {
    Name = "example-vm"
  }
}

# You would need to configure your specific provider credentials and adapt the resource
# based on your cloud provider (AWS, Azure, GCP, etc.)