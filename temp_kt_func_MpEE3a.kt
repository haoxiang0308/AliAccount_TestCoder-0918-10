fun filterStrings(inputList: List<String>): List<String> {
    return inputList.filter { it.length > 5 }
}

// Пример использования
fun main() {
    val strings = listOf("hello", "world", "Kotlin", "is", "awesome", "fun")
    val filteredStrings = filterStrings(strings)
    println(filteredStrings) // Выведет: [Kotlin, awesome]
}