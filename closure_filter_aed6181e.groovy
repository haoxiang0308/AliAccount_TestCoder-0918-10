// Замыкание для фильтрации списка, оставляющее только четные числа
def filterEven = { list ->
    return list.findAll { it % 2 == 0 }
}

// Пример использования замыкания
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterEven(numbers)
println "Оригинальный список: $numbers"
println "Четные числа: $evenNumbers"

// Замыкание также можно использовать как функцию высшего порядка
def filterByCondition = { condition, list ->
    return list.findAll(condition)
}

// Пример использования с другим условием (например, числа больше 5)
def numbersGreaterThanFive = filterByCondition({ it > 5 }, numbers)
println "Числа больше 5: $numbersGreaterThanFive"