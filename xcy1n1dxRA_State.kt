/**
 * Classe selada que representa diferentes estados em um sistema
 */
sealed class State {
    object Loading : State()
    object Success : State()
    object Error : State()
    data class Data(val content: String) : State()
    data class Progress(val percentage: Int) : State()
}

// Exemplo de uso da classe selada
fun handleState(state: State) {
    when (state) {
        is State.Loading -> println("Carregando...")
        is State.Success -> println("Operação bem-sucedida!")
        is State.Error -> println("Ocorreu um erro!")
        is State.Data -> println("Dados recebidos: ${state.content}")
        is State.Progress -> println("Progresso: ${state.percentage}%")
    }
}

// Função principal para demonstração
fun main() {
    val states = listOf(
        State.Loading,
        State.Success,
        State.Error,
        State.Data("Informações importantes"),
        State.Progress(75)
    )
    
    states.forEach { state ->
        handleState(state)
    }
}