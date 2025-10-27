fun filterStrings(stringList: List<String>, minLength: Int = 0): List<String> {
    return stringList.filter { it.length >= minLength }
}

// Пример использования
fun main() {
    val strings = listOf("hello", "world", "kotlin", "programming", "ai")
    val filtered = filterStrings(strings, 5)
    println(filtered) // Выведет: [hello, world, kotlin, programming]
}