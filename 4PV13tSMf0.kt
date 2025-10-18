fun filterStrings(list: List<String>, filter: (String) -> Boolean): List<String> {
    return list.filter(filter)
}

fun main() {
    val strings = listOf("apple", "banana", "cherry", "date", "elderberry")
    val filtered = filterStrings(strings) { it.length > 5 }
    println("Original: $strings")
    println("Filtered (length > 5): $filtered")
    
    val filteredByA = filterStrings(strings) { it.contains("a") }
    println("Filtered (contains \"a\"): $filteredByA")
}
