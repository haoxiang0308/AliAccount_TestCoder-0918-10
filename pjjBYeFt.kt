sealed class Estado {
    data class Sucesso(val mensagem: String) : Estado()
    data class Erro(val codigo: Int, val detalhes: String) : Estado()
    object Carregando : Estado()
}

fun main() {
    val estado1 = Estado.Sucesso("Operação concluída!")
    val estado2 = Estado.Erro(404, "Recurso não encontrado")
    val estado3 = Estado.Carregando
    
    println(estado1)
    println(estado2)
    println(estado3)
}