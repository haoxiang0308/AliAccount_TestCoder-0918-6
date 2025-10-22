import kotlinx.coroutines.*
import java.io.File
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.util.*

// 使用协程发起网络请求
suspend fun performNetworkRequest(): String = withContext(Dispatchers.IO) {
    try {
        // 创建HTTP客户端
        val client = HttpClient.newHttpClient()
        
        // 创建HTTP请求
        val request = HttpRequest.newBuilder()
            .uri(URI("https://httpbin.org/get"))
            .GET()
            .build()
        
        // 发送请求并获取响应
        val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
        "HTTP ${response.statusCode()}: ${response.body().take(100)}..." // 只取前100个字符作为示例
    } catch (e: Exception) {
        "网络请求失败: ${e.message}"
    }
}

// 保存内容到随机命名的.kt文件
fun saveToRandomKtFile(content: String) {
    val randomFileName = "RandomFile_${UUID.randomUUID()}.kt"
    val file = File("/workspace/$randomFileName")
    file.writeText(content)
    println("文件已保存为: $randomFileName")
}

fun main() = runBlocking {
    println("开始网络请求...")
    
    // 执行网络请求
    val result = performNetworkRequest()
    println("收到响应: $result")
    
    // 创建要保存的内容
    val fileContent = """
        // 保存的网络请求结果
        fun getNetworkResult(): String {
            return "$result"
        }
        
        fun main() {
            println("网络请求结果: ${'$'}{getNetworkResult()}")
        }
    """.trimIndent()
    
    // 保存到随机命名的.kt文件
    saveToRandomKtFile(fileContent)
    
    println("任务完成!")
}