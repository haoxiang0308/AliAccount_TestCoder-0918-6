import kotlinx.coroutines.*

// 模拟网络请求的函数
suspend fun performNetworkRequest(url: String): String {
    println("Making request to: $url")
    delay(1000) // 模拟网络延迟
    return """
        {
            "status": "success",
            "url": "$url",
            "data": "Sample response data",
            "timestamp": "${System.currentTimeMillis()}",
            "coroutine_id": "${Thread.currentThread().name}"
        }
    """.trimIndent()
}

// 保存响应到随机命名的.kt文件
fun saveResponseToFile(response: String) {
    val fileName = "ApiResponse_${System.currentTimeMillis()}_${(1000..9999).random()}.kt"
    val fileContent = """// Generated at: ${java.util.Date()}
// Request response saved to this random-named Kotlin file

object ApiResponse {
    const val RESPONSE = "${response.replace("\"", "\\\"").replace("\n", "\\n")}"
    
    fun printResponse() {
        println("API Response: $RESPONSE")
    }
}
"""
    java.io.File(fileName).writeText(fileContent)
    println("Response saved to: $fileName")
}

fun main() = runBlocking {
    println("Starting Kotlin Coroutines Network Request Demo")
    println("===============================================")
    
    try {
        // 并发发起多个网络请求（模拟）
        val requests = listOf(
            async { performNetworkRequest("https://api.example.com/users") },
            async { performNetworkRequest("https://api.example.com/posts") },
            async { performNetworkRequest("https://api.example.com/comments") }
        )
        
        // 等待所有请求完成
        val responses = requests.awaitAll()
        
        // 显示所有响应
        responses.forEachIndexed { index, response ->
            println("\nResponse $index: $response")
            
            // 将每个响应保存到单独的随机命名的.kt文件
            saveResponseToFile(response)
        }
        
        println("\nAll requests completed and saved to random .kt files!")
        
    } catch (e: Exception) {
        println("An error occurred: ${e.message}")
        e.printStackTrace()
    }
}