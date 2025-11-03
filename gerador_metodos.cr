# Macro para gerar métodos em Crystal
module GeradorMetodos
  macro define_metodos(*nomes)
    {% for nome in nomes %}
      def {{nome.id}}
        puts "Executando método {{nome}}"
      end
    {% endfor %}
  end
end

# Exemplo de uso do macro
class Exemplo
  include GeradorMetodos
  
  define_metodos(hello, world, crystal, macro)
end

# Testando os métodos gerados
ex = Exemplo.new
ex.hello
ex.world
ex.crystal
ex.macro