fun filterStrings(stringList: List<String>, filterPredicate: (String) -> Boolean): List<String> {
    return stringList.filter(filterPredicate)
}

// Example usage:
fun main() {
    val strings = listOf("apple", "banana", "cherry", "date", "elderberry")
    val filtered = filterStrings(strings) { it.length > 5 }
    println("Original: $strings")
    println("Filtered (length > 5): $filtered")
    
    val startsWithA = filterStrings(strings) { it.startsWith("a", ignoreCase = true) }
    println("Filtered (starts with 'a'): $startsWithA")
}