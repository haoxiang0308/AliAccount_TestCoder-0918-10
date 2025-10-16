// Замыкание для фильтрации списка, оставляющее только четные числа
def filterEven = { list ->
    return list.findAll { it % 2 == 0 }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterEven(numbers)
println "Оригинальный список: $numbers"
println "Четные числа: $evenNumbers"

// Замыкание можно использовать и для других списков
def moreNumbers = [11, 12, 13, 14, 15, 16]
def moreEvenNumbers = filterEven(moreNumbers)
println "Другой список: $moreNumbers"
println "Его четные числа: $moreEvenNumbers"
