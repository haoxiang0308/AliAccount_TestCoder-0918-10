# Variáveis para entrada de usuário no Terraform

variable "instance_type" {
  description = "Tipo de instância para o recurso"
  type        = string
  default     = "t3.micro"
}

variable "region" {
  description = "Região AWS para deploy"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Ambiente (dev, staging, prod)"
  type        = string
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "O ambiente deve ser 'dev', 'staging' ou 'prod'."
  }
}

variable "instance_count" {
  description = "Número de instâncias a serem criadas"
  type        = number
  default     = 1
}

variable "tags" {
  description = "Tags a serem aplicadas aos recursos"
  type        = map(string)
  default = {
    Owner = "team-name"
    Project = "project-name"
  }
}