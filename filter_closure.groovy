// Groovy closure for filtering a list
def filterClosure = { list, condition ->
    return list.findAll(condition)
}

// Example usage:
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
println "Even numbers: ${evenNumbers}"

def greaterThanFive = filterClosure(numbers) { it > 5 }
println "Numbers greater than 5: ${greaterThanFive}"

// More generic filter function using closure
def createFilter = { closure ->
    return { list -> list.findAll(closure) }
}

// Example of using the filter creator
def stringList = ["apple", "banana", "cherry", "date"]
def longWordsFilter = createFilter { it.length() > 5 }
def longWords = longWordsFilter(stringList)
println "Words with more than 5 characters: ${longWords}"