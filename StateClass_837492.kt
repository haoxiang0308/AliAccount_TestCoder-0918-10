/**
 * Classe selada para representar diferentes estados
 */
sealed class State {
    object Loading : State()
    object Success : State()
    object Error : State()
    data class Data(val value: String) : State()
}

// Exemplo de uso
fun main() {
    val states: List<State> = listOf(
        State.Loading,
        State.Success,
        State.Error,
        State.Data("Exemplo de dados")
    )
    
    states.forEach { state ->
        when (state) {
            is State.Loading -> println("Estado: Carregando...")
            is State.Success -> println("Estado: Sucesso!")
            is State.Error -> println("Estado: Erro ocorrido")
            is State.Data -> println("Estado: Dados - ${state.value}")
        }
    }
}