import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

/**
 * 使用Kotlin协程发起网络请求的示例
 */
class NetworkRequestWithCoroutines {
    
    /**
     * 发起GET请求的挂起函数
     */
    suspend fun makeGetRequest(url: String): String = withContext(Dispatchers.IO) {
        val connection = URL(url).openConnection() as HttpURLConnection
        try {
            connection.requestMethod = "GET"
            connection.connectTimeout = 5000 // 5秒超时
            connection.readTimeout = 5000
            
            val responseCode = connection.responseCode
            if (responseCode == HttpURLConnection.HTTP_OK) {
                val reader = BufferedReader(InputStreamReader(connection.inputStream))
                val response = StringBuilder()
                var line: String?
                
                while (reader.readLine().also { line = it } != null) {
                    response.append(line)
                }
                reader.close()
                
                response.toString()
            } else {
                throw Exception("HTTP请求失败，状态码: $responseCode")
            }
        } finally {
            connection.disconnect()
        }
    }
    
    /**
     * 并发发起多个网络请求
     */
    suspend fun makeMultipleRequests() {
        val urls = listOf(
            "https://httpbin.org/get",
            "https://httpbin.org/headers",
            "https://jsonplaceholder.typicode.com/posts/1"
        )
        
        // 使用async并发发起请求
        val deferredResults = urls.map { url ->
            async { makeGetRequest(url) }
        }
        
        // 等待所有请求完成
        val results = deferredResults.awaitAll()
        
        results.forEachIndexed { index, result ->
            println("请求 $index 结果长度: ${result.length} 字符")
            if (result.length > 200) {
                println("前200个字符: ${result.take(200)}...")
            } else {
                println("完整响应: $result")
            }
            println("---")
        }
    }
}

/**
 * 主函数演示协程网络请求
 */
suspend fun main() {
    val networkRequest = NetworkRequestWithCoroutines()
    
    println("开始发起网络请求...")
    
    try {
        // 单个请求示例
        println("\n=== 单个请求示例 ===")
        val result = networkRequest.makeGetRequest("https://httpbin.org/get")
        println("响应长度: ${result.length} 字符")
        println("前100个字符: ${result.take(100)}...")
        
        // 并发请求示例
        println("\n=== 并发请求示例 ===")
        networkRequest.makeMultipleRequests()
        
    } catch (e: Exception) {
        println("请求过程中发生错误: ${e.message}")
        e.printStackTrace()
    }
    
    println("\n所有请求完成！")
}