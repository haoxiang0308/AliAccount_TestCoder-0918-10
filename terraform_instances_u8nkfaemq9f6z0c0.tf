# Lista de instancias en HCL
# Archivo generado aleatoriamente

variable "instance_names" {
  description = "Lista de nombres para las instancias"
  type        = list(string)
  default     = ["web-server-1", "web-server-2", "db-server-1", "api-server-1"]
}

variable "instance_count" {
  description = "Número de instancias a crear"
  type        = number
  default     = 3
}

# Ejemplo 1: Usando count para crear múltiples instancias
resource "aws_instance" "example" {
  count = var.instance_count

  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t2.micro"

  tags = {
    Name = "${var.instance_names[count.index]}-instance"
    Env  = "production"
  }
}

# Ejemplo 2: Usando for_each con un mapa
locals {
  instances = {
    "primary"   = { ami = "ami-0c55b159cbfafe1f0", type = "t2.micro" }
    "secondary" = { ami = "ami-0c55b159cbfafe1f0", type = "t2.small" }
    "tertiary"  = { ami = "ami-0c55b159cbfafe1f0", type = "t2.medium" }
  }
}

resource "aws_instance" "example_map" {
  for_each = local.instances

  ami           = each.value.ami
  instance_type = each.value.type

  tags = {
    Name = "${each.key}-instance"
    Env  = "development"
  }
}

# Ejemplo 3: Usando for expressions para generar una lista
output "instance_ids" {
  description = "IDs de las instancias creadas"
  value       = [for inst in aws_instance.example : inst.id]
}

output "instance_hostnames" {
  description = "Nombres de las instancias"
  value       = [for name in var.instance_names : upper(name)]
}
