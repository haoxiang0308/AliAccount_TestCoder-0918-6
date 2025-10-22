import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchDataFromNetwork(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络请求延迟
        delay(1000)
        // 返回模拟数据
        """
        {
            "status": "success",
            "data": "Sample data from network request",
            "timestamp": "${System.currentTimeMillis()}"
        }
        """.trimIndent()
    }
}

// 保存数据到随机命名的.kt文件
fun saveToRandomKtFile(content: String) {
    val randomFileName = "Generated_${UUID.randomUUID()}.kt"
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
    }
}