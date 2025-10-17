import java.io.File
import java.util.*

// 简单的网络请求模拟，不使用协程库
fun fetchData(): String {
    // 模拟网络请求延迟
    Thread.sleep(1000)
    return "模拟网络请求结果 - ${Date()}"
}

fun main() {
    val result = fetchData()
    
    // 生成随机文件名
    val randomFileName = "result_${UUID.randomUUID()}.kt"
    
    // 将结果保存到随机命名的.kt文件中
    File(randomFileName).writeText("// 网络请求结果\nval result = \"$result\"\n")
    
    println("结果已保存到文件: $randomFileName")
}