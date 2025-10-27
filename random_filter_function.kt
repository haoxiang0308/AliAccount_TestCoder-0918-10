/**
 * Функция для фильтрации списка строк по заданному условию
 * @param list Список строк для фильтрации
 * @param predicate Условие фильтрации
 * @return Отфильтрованный список строк
 */
fun filterStrings(list: List<String>, predicate: (String) -> Boolean): List<String> {
    return list.filter(predicate)
}

// Пример использования функции
fun main() {
    val words = listOf("hello", "world", "kotlin", "programming", "language")
    
    // Фильтрация строк, длина которых больше 5 символов
    val longWords = filterStrings(words) { it.length > 5 }
    println("Слова с длиной больше 5: $longWords")
    
    // Фильтрация строк, начинающихся с буквы 'k'
    val wordsStartingWithK = filterStrings(words) { it.startsWith('k') }
    println("Слова, начинающиеся с 'k': $wordsStartingWithK")
    
    // Фильтрация строк, содержащих букву 'o'
    val wordsContainingO = filterStrings(words) { it.contains('o') }
    println("Слова, содержащие 'o': $wordsContainingO")
}