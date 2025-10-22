import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 简化的网络请求模拟
suspend fun fetchDataFromNetwork(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络请求延迟
        delay(1000)
        // 返回模拟数据
        """
        {
            "status": "success",
            "data": "Sample data from network request",
            "timestamp": "${System.currentTimeMillis()}",
            "user": "kotlin_coroutine_demo"
        }
        """.trimIndent()
    }
}

// 保存数据到随机命名的.kt文件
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
            const val RESPONSE_DATA = \"\"\"$content\"\"\"
        }
        """.trimIndent()
    )
    
    println("Data saved to: $randomFileName")
}

fun main() = runBlocking {
    println("Starting network request simulation...")
    
    try {
        // 发起网络请求（模拟）
        val result = fetchDataFromNetwork()
        println("Network request completed with result: $result")
        
        // 保存到随机命名的.kt文件
        saveToRandomKtFile(result)
        
    } catch (e: Exception) {
        println("Error occurred: ${e.message}")
    }
}