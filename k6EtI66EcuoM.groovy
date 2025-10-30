// Exemplo de closure em Groovy para manipular coleções

// Closure para dobrar os valores de uma lista
def doubleClosure = { it * 2 }

// Closure para filtrar números pares
def evenFilter = { it % 2 == 0 }

// Closure para somar dois números
def sumClosure = { a, b -> a + b }

// Exemplo de uso com uma lista
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println "Lista original: ${numbers}"

// Usando o closure para dobrar os valores
def doubled = numbers.collect(doubleClosure)
println "Valores dobrados: ${doubled}"

// Usando o closure para filtrar números pares
def evens = numbers.findAll(evenFilter)
println "Números pares: ${evens}"

// Usando o closure para somar todos os números
def total = numbers.inject(0, sumClosure)
println "Soma total: ${total}"

// Exemplo de closure com string
def stringProcessor = { String str -> str.toUpperCase().reverse() }
def words = ["hello", "world", "groovy", "closure"]
def processedWords = words.collect(stringProcessor)
println "Palavras processadas: ${processedWords}"