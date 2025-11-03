import kotlinx.coroutines.*
import java.io.File
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.time.Duration
import kotlin.random.Random

// 简化版本，使用Java 11+ 的HttpClient
suspend fun performNetworkRequest(): String = withContext(Dispatchers.IO) {
    try {
        val client = HttpClient.newBuilder()
            .connectTimeout(Duration.ofSeconds(10))
            .build()
        
        val request = HttpRequest.newBuilder()
            .uri(URI("https://httpbin.org/get"))
            .timeout(Duration.ofSeconds(10))
            .GET()
            .build()
        
        val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
        response.body()
    } catch (e: Exception) {
        "Error: ${e.message}"
    }
}

fun generateRandomFileName(): String {
    val charset = "abcdefghijklmnopqrstuvwxyz"
    val sb = StringBuilder()
    repeat(10) {
        sb.append(charset[Random.nextInt(charset.length)])
    }
    return "${sb}.kt"
}

suspend fun main() = runBlocking {
    println("发起网络请求...")
    
    // 执行网络请求
    val result = withTimeoutOrNull(15000) { // 设置15秒超时
        performNetworkRequest()
    } ?: "Request timed out"
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    val filePath = "/workspace/$randomFileName"
    
    // 将结果保存到随机命名的.kt文件
    File(filePath).writeText("// 网络请求结果\nval networkResult = \"\"\"$result\"\"\"")
    
    println("网络请求结果已保存到: $filePath")
    println("随机文件名: $randomFileName")
    
    // 验证文件是否创建成功
    if (File(filePath).exists()) {
        println("文件创建成功！")
        println("文件内容预览：")
        println(File(filePath).readText().take(200) + if (File(filePath).readText().length > 200) "..." else "")
    } else {
        println("文件创建失败！")
    }
}