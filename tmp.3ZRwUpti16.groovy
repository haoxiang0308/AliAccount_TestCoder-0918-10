FilterClosure = { list, condition -> list.findAll(condition) }

// Пример использования
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
evenNumbers = FilterClosure(numbers) { it % 2 == 0 }
println 'Четные числа: ' + evenNumbers

strings = ['apple', 'banana', 'cherry', 'date', 'elderberry']
longStrings = FilterClosure(strings) { it.length() > 5 }
println 'Строки длиннее 5 символов: ' + longStrings
