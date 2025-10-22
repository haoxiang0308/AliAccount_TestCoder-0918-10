// Замыкание Groovy для фильтрации списка с использованием каррирования
def filterList = { condition ->
    { list ->
        list.findAll(condition)
    }
}

// Композиция фильтров - возможность комбинировать фильтры
def composeFilters = { filter1, filter2 ->
    { item ->
        filter1(item) && filter2(item)
    }
}

// Примеры использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]

// Базовые фильтры
def evenFilter = filterList { it % 2 == 0 }
def greaterThanFiveFilter = filterList { it > 5 }
def lessThanTenFilter = filterList { it < 10 }

// Композиция фильтров
def evenAndGreaterThanFive = composeFilters({ it % 2 == 0 }, { it > 5})
def evenGreaterThanFiveFilter = filterList(evenAndGreaterThanFive)

def compositeFilter = composeFilters(
    { it % 2 == 0 },  // четные
    { it > 3 && it < 9 }  // больше 3 и меньше 9
)
def filteredWithComposite = filterList(compositeFilter)(numbers)

println "Исходный список: ${numbers}"
println "Четные числа: ${evenFilter(numbers)}"
println "Числа > 5: ${greaterThanFiveFilter(numbers)}"
println "Числа < 10: ${lessThanTenFilter(numbers)}"
println "Четные числа > 5: ${evenGreaterThanFiveFilter(numbers)}"
println "Четные числа > 3 и < 9: ${filteredWithComposite}"

// Фильтрация объектов
class Person {
    String name
    int age
    
    String toString() {
        return "${name} (${age})"
    }
}

def people = [
    new Person(name: "Иван", age: 25),
    new Person(name: "Мария", age: 30),
    new Person(name: "Петр", age: 17),
    new Person(name: "Анна", age: 22)
]

def adultsFilter = filterList { it.age >= 18 }
def youngFilter = filterList { it.age < 25 }

println ""
println "Все люди: ${people}"
println "Совершеннолетние: ${adultsFilter(people)}"
println "Младше 25 лет: ${youngFilter(people)}"