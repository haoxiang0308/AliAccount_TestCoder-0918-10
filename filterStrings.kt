fun filterStrings(list: List<String>, keyword: String): List<String> {
    return list.filter { it.contains(keyword, ignoreCase = true) }
}

fun main() {
    val strings = listOf("Hello", "filter me", "Kotlin", "filter this", "Goodbye")
    val filtered = filterStrings(strings, "filter")
    println("Filtered strings: $filtered")
}