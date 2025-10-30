# Exemplo de uso das variáveis em um recurso

# Este é apenas um exemplo conceitual, não executável sem providers adequados

/*
resource "aws_instance" "example" {
  count         = var.instance_count
  instance_type = var.instance_type
  ami           = "ami-12345678" # Este valor deve ser ajustado para sua região
  availability_zone = "${var.region}a"

  tags = merge(var.tags, {
    Name = "instance-${count.index}"
  })
}
*/

# Exibindo valores das variáveis como output (comentado para evitar erros sem provider)
/*
output "instance_details" {
  value = {
    type  = var.instance_type
    count = var.instance_count
    region = var.region
    environment = var.environment
    tags  = var.tags
  }
}
*/