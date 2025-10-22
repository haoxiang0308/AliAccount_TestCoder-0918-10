// Альтернативная реализация замыкания Groovy для фильтрации списка
def createFilter = { predicate ->
    return { list ->
        return list.findAll(predicate)
    }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Создаем конкретные фильтры
def evenFilter = createFilter { it % 2 == 0 }
def oddFilter = createFilter { it % 2 != 0 }
def greaterThanFiveFilter = createFilter { it > 5 }

// Применяем фильтры
def evenNumbers = evenFilter(numbers)
def oddNumbers = oddFilter(numbers)
def numbersGreaterThanFive = greaterThanFiveFilter(numbers)

println "Все числа: ${numbers}"
println "Четные числа: ${evenNumbers}"
println "Нечетные числа: ${oddNumbers}"
println "Числа больше 5: ${numbersGreaterThanFive}"

// Фильтрация строк
def words = ["Groovy", "Java", "Python", "JavaScript", "C", "Rust"]

def longWordsFilter = createFilter { it.length() >= 6 }
def javaRelatedFilter = createFilter { it.contains("Java") }

def longWords = longWordsFilter(words)
def javaRelatedWords = javaRelatedFilter(words)

println ""
println "Все слова: ${words}"
println "Слова длиной 6 и более символов: ${longWords}"
println "Слова, содержащие 'Java': ${javaRelatedWords}"