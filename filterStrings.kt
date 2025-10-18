fun filterStrings(inputList: List<String>, minLength: Int = 5): List<String> {
    return inputList.filter { it.length > minLength }
}

fun main() {
    val strings = listOf("hello", "world", "Kotlin", "is", "awesome")
    val filtered = filterStrings(strings)
    println(filtered)
}