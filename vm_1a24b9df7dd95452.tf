# Terraform configuration for a virtual machine
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = var.aws_region
}

# Variable definitions
variable "aws_region" {
  description = "AWS region for the resources"
  type        = string
  default     = "us-west-2"
}

variable "instance_type" {
  description = "Instance type for the VM"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID for the VM"
  type        = string
  default     = "ami-0c02fb55956c7d316"  # Amazon Linux 2 AMI
}

# Virtual Machine Resource
resource "aws_instance" "vm" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "terraform-vm"
  }
}

# Output the public IP of the VM
output "vm_public_ip" {
  description = "Public IP address of the VM"
  value       = aws_instance.vm.public_ip
}