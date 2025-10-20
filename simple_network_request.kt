import kotlinx.coroutines.*
import java.io.File
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.util.*

// 使用Java的HttpClient发起真正的网络请求
suspend fun fetchNetworkData(): String {
    return withContext(Dispatchers.IO) {
        try {
            val client = HttpClient.newHttpClient()
            val request = HttpRequest.newBuilder()
                .uri(URI("https://httpbin.org/get"))
                .timeout(java.time.Duration.ofSeconds(10))
                .GET()
                .build()
            
            val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
            response.body()
        } catch (e: Exception) {
            // 如果网络请求失败，返回错误信息
            "{\n    \"error\": \"${e.message}\",\n    \"timestamp\": \"${Date()}\"\n}"
        }
    }
}

fun generateRandomFileName(): String {
    val random = Random()
    val sb = StringBuilder()
    repeat(8) {
        sb.append(('a'..'z').random())
    }
    return "${sb}_network_response.kt"
}

suspend fun main() {
    println("发起网络请求...")
    
    // 使用协程获取网络数据
    val networkData = fetchNetworkData()
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    val filePath = "/workspace/$randomFileName"
    
    // 将数据保存到文件
    File(filePath).writeText("""
        // 随机生成的网络请求响应文件
        // 生成时间: ${Date()}
        
        val networkResponse = ${
            if (networkData.length > 500) {
                // 如果响应太长，截取部分内容
                networkData.substring(0, minOf(networkData.length, 500)) + "\n        ... (响应内容被截取) ..."
            } else networkData
        }
        
        fun printResponse() {
            println("网络响应数据:")
            println(networkResponse)
        }
        
        // 调用示例
        fun main() {
            printResponse()
        }
    """.trimIndent())
    
    println("网络请求完成，数据已保存到: $filePath")
    println("文件内容:")
    println(File(filePath).readText())
}