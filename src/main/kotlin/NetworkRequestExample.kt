import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun performNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络请求延迟
        delay(1000)
        // 返回模拟的网络响应
        "Response from network request: ${Date()}"
    }
}

// 生成随机文件名
fun generateRandomFileName(extension: String = "kt"): String {
    val random = Random()
    val sb = StringBuilder()
    for (i in 0 until 10) {
        sb.append(('a'..'z').random())
    }
    return "${sb.toString()}.$extension"
}

// 保存内容到随机命名的文件
fun saveToRandomFile(content: String, extension: String = "kt"): String {
    val randomFileName = generateRandomFileName(extension)
    val file = File("/workspace/$randomFileName")
    file.writeText(content)
    return file.absolutePath
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    // 执行网络请求
    val result = performNetworkRequest()
    println("网络请求完成: $result")
    
    // 准备要保存的内容
    val fileContent = """
        // 网络请求结果保存文件
        // 生成时间: ${Date()}
        
        fun getNetworkResult(): String {
            return "$result"
        }
        
        fun main() {
            println("网络请求结果: ${'$'}{getNetworkResult()}")
        }
    """.trimIndent()
    
    // 保存到随机命名的.kt文件
    val filePath = saveToRandomFile(fileContent)
    println("网络请求结果已保存到: $filePath")
}