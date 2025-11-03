# Macro em Crystal para gerar métodos com nomes e comportamentos específicos
module GeradorAvancado
  macro criar_metodos_com_retorno(**metodos)
    {% for chave, valor in metodos %}
      def {{chave.id}}
        {% if valor.is_a?(String) || valor.is_a?(Number) %}
          {{valor}}
        {% elsif valor.is_a?(Symbol) %}
          :{{valor.id}}
        {% else %}
          {{valor}}
        {% end %}
      end
    {% end %}
  end
  
  # Outro macro para criar métodos getter/setter
  macro criar_acessor(*nomes)
    {% for nome in nomes %}
      def {{nome.id}}
        @{{nome.id}}
      end
      
      def {{nome.id}}=(valor)
        @{{nome.id}} = valor
      end
    {% end %}
  end
end

# Exemplo de uso dos macros
class ExemploAvancado
  include GeradorAvancado
  
  # Criando métodos com retorno específico
  criar_metodos_com_retorno(
    nome: "Crystal Macro",
    versao: 1.0,
    ativo: true,
    linguagem: :crystal
  )
  
  # Criando acessores
  criar_acessor(valor, contador, descricao)
  
  # Inicializando variáveis de instância
  def initialize
    @valor = 0
    @contador = 0
    @descricao = ""
  end
end

# Testando os métodos gerados
ex = ExemploAvancado.new

puts "Métodos com retorno:"
puts ex.nome
puts ex.versao
puts ex.ativo
puts ex.linguagem

puts "\nMétodos getter/setter:"
ex.valor = 42
puts "Valor: #{ex.valor}"

ex.contador = 100
puts "Contador: #{ex.contador}"

ex.descricao = "Teste de macro"
puts "Descrição: #{ex.descricao}"