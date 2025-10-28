// Groovy closure for filtering a list
def filterClosure = { predicate ->
    return { list ->
        return list.findAll(predicate)
    }
}

// Example usage:
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure { it % 2 == 0 }(numbers)
def greaterThanFive = filterClosure { it > 5 }(numbers)

println "Original list: ${numbers}"
println "Even numbers: ${evenNumbers}"
println "Numbers greater than 5: ${greaterThanFive}"

// More examples with different data types
def words = ["apple", "banana", "cherry", "date", "elderberry"]
def longWords = filterClosure { it.length() > 5 }(words)
println "Words with length > 5: ${longWords}"

def people = [
    [name: "Alice", age: 25],
    [name: "Bob", age: 30], 
    [name: "Charlie", age: 35],
    [name: "Diana", age: 28]
]
def adultsOver30 = filterClosure { it.age > 30 }(people)
println "People over 30: ${adultsOver30}"