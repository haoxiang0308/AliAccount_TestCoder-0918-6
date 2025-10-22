import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

val client = HttpClient()

suspend fun fetchDataFromNetwork(): String {
    return try {
        val response: HttpResponse = client.get("https://httpbin.org/json")
        response.bodyAsText()
    } catch (e: Exception) {
        // 如果网络请求失败，返回模拟数据
        """
        {
            "status": "error",
            "error": "${e.message}",
            "timestamp": "${System.currentTimeMillis()}"
        }
        """.trimIndent()
    }
}

fun saveToRandomKtFile(content: String) {
    val randomFileName = "Response_${UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    
    file.writeText(
        """
        /*
         * Generated file with network request result
         * Created at: ${Date()}
         */
        
        object NetworkResponse {
            const val RESPONSE_DATA = ${content.replace("\n", "\\n")}
        }
        """.trimIndent()
    )
    
    println("Data saved to: $randomFileName")
}

fun main() = runBlocking {
    println("Starting network request...")
    
    try {
        // 发起网络请求
        val result = fetchDataFromNetwork()
        println("Network request completed with result: $result")
        
        // 保存到随机命名的.kt文件
        saveToRandomKtFile(result)
        
    } catch (e: Exception) {
        println("Error occurred: ${e.message}")
    } finally {
        client.close()
    }
}