// Groovy closure to manipulate collections
def processCollection = { collection ->
    // Example: filter even numbers, square them, and sort in descending order
    return collection
        .findAll { it % 2 == 0 }  // Filter even numbers
        .collect { it * it }       // Square each number
        .sort { a, b -> b <=> a }  // Sort in descending order
}

// Example usage
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def result = processCollection(numbers)

println "Original collection: ${numbers}"
println "Processed collection: ${result}"

// Additional example with strings
def processStrings = { strings ->
    return strings
        .findAll { it.length() > 3 }  // Filter strings longer than 3 characters
        .collect { it.toUpperCase() }  // Convert to uppercase
        .sort()                       // Sort alphabetically
}

def words = ["hello", "hi", "groovy", "closure", "code", "a", "programming"]
def processedWords = processStrings(words)

println "\nOriginal strings: ${words}"
println "Processed strings: ${processedWords}"