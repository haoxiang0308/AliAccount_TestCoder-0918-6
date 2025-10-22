import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun performNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 模拟从网络获取的数据
        """
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "${Date()}",
                "id": ${Random().nextInt(10000)}
            }
        }
        """.trimIndent()
    }
}

// 生成随机文件名的.kt文件
fun generateRandomFileName(): String {
    val random = Random()
    val chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    val fileName = StringBuilder()
    
    for (i in 0 until 10) {
        fileName.append(chars[random.nextInt(chars.length)])
    }
    
    return "/workspace/${fileName}.kt"
}

// 将内容保存到随机命名的.kt文件中
suspend fun saveToRandomFile(content: String) {
    val fileName = generateRandomFileName()
    val file = File(fileName)
    
    withContext(Dispatchers.IO) {
        file.writeText(content)
        println("Content saved to: ${file.absolutePath}")
    }
}

// 主函数
suspend fun main() {
    println("发起网络请求...")
    
    try {
        val result = performNetworkRequest()
        println("网络请求成功，响应内容：")
        println(result)
        
        // 创建保存到文件的内容
        val fileContent = """
            // Generated at ${Date()}
            // Network request result
            
            fun getNetworkResult(): String {
                return \"\"\"$result\"\"\"
            }
            
            fun main() {
                println("从网络获取的数据：")
                println(getNetworkResult())
            }
        """.trimIndent()
        
        saveToRandomFile(fileContent)
        println("完成！")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}