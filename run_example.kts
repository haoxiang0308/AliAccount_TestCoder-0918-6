#!/usr/bin/env kotlin

@file:DependsOn("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.6.4")

import kotlinx.coroutines.*
import java.io.File
import java.net.URL
import java.util.*

// 使用Kotlin协程发起网络请求的示例
suspend fun fetchDataFromNetwork(): String {
    return withContext(Dispatchers.IO) {
        try {
            // 示例API - 获取随机用户数据
            val url = "https://jsonplaceholder.typicode.com/users/1"
            val response = URL(url).readText()
            response
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
}

fun generateRandomKotlinFileName(): String {
    val random = Random()
    val fileName = "NetworkResponse_${System.currentTimeMillis()}_${random.nextInt(10000)}.kt"
    return fileName
}

suspend fun main() {
    println("开始发起网络请求...")
    
    // 使用协程发起网络请求
    val responseData = fetchDataFromNetwork()
    
    println("网络请求完成，数据: $responseData")
    
    // 生成随机文件名
    val randomFileName = generateRandomKotlinFileName()
    val filePath = "/workspace/$randomFileName"
    
    println("将数据保存到文件: $filePath")
    
    // 将响应数据保存到随机命名的.kt文件中
    File(filePath).writeText("// 网络请求响应数据\nval networkResponse = \"\"\"$responseData\"\"\"")
    
    println("数据已保存到 $randomFileName")
}

// 启动主协程
runBlocking {
    main()
}