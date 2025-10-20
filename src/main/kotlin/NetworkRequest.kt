import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 添加一个简单的网络请求示例
suspend fun fetchNetworkData(): String {
    // 这里模拟一个网络请求
    delay(1000) // 模拟网络延迟
    return """
        {
            "status": "success",
            "data": "Sample network response data",
            "timestamp": "${Date()}",
            "random_id": "${UUID.randomUUID()}"
        }
    """.trimIndent()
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
    val networkData = withContext(Dispatchers.IO) {
        fetchNetworkData()
    }
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    val filePath = "/workspace/$randomFileName"
    
    // 将数据保存到文件
    File(filePath).writeText("""
        // 随机生成的网络请求响应文件
        // 生成时间: ${Date()}
        
        val networkResponse = ${networkData.replace("\n", "\n        ")}
        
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