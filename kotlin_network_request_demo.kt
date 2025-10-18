/**
 * Kotlin协程网络请求示例
 * 此脚本演示如何使用Kotlin协程发起网络请求，
 * 并将响应结果保存到随机命名的.kt文件中
 */

import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

fun main() {
    runBlocking {
        val client = HttpClient {
            expectSuccess = true
        }
        
        try {
            // 发起网络请求
            val response = client.get("https://httpbin.org/json") // 使用一个公共API进行测试
            val responseBody = response.bodyAsText()
            
            println("Response received: $responseBody")
            
            // 生成随机文件名
            val randomFileName = "random_file_${UUID.randomUUID()}.kt"
            val file = File(randomFileName)
            
            // 将响应内容写入随机命名的.kt文件
            file.writeText("// Network request result saved at: ${Date()}\n")
            file.appendText("// Request URL: https://httpbin.org/json\n")
            file.appendText("val networkResponse = \"\"\"\n")
            file.appendText(responseBody)
            file.appendText("\n\"\"\"")
            
            println("Response saved to: $randomFileName")
            
        } catch (e: Exception) {
            println("Error occurred: ${e.message}")
            e.printStackTrace()
        } finally {
            client.close()
        }
    }
}