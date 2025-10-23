import kotlinx.coroutines.*
import java.io.File

// 模拟网络请求函数
suspend fun performNetworkRequest(): String {
    println("开始执行网络请求...")
    delay(1000) // 模拟网络延迟
    return "网络请求成功: 2025-10-23 12:05:00"
}

// 主函数
fun main() = runBlocking {
    try {
        val result = withTimeout(5000) { // 设置超时时间为5秒
            performNetworkRequest()
        }
        println(result)
        
        // 将结果保存到文件
        val fileName = "network_result.txt"
        File(fileName).writeText(result)
        println("结果已保存到: $fileName")
        
    } catch (e: TimeoutCancellationException) {
        println("网络请求超时")
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
    }
}
