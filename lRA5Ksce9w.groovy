// Groovy closure for filtering a list with random filename
def filterClosure = { list, condition ->
    return list.findAll(condition)
}

// Example usage of the filter closure
def sampleList = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]
def filteredList = filterClosure(sampleList) { it % 2 == 0 }  // Get even numbers
println "Original list: ${sampleList}"
println "Filtered (even numbers): ${filteredList}"

// Another example: filter strings by length
def words = ["Groovy", "closure", "filter", "list", "example", "code"]
def longWords = filterClosure(words) { it.size() > 5 }
println "Words with length > 5: ${longWords}"

// Yet another example: filter numbers greater than a threshold
def thresholdFilter = { number -> number > 7 }
def filteredByThreshold = filterClosure(sampleList, thresholdFilter)
println "Numbers greater than 7: ${filteredByThreshold}"