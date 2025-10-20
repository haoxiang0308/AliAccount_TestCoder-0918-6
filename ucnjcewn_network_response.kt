// 随机生成的网络请求响应文件
// 生成时间: 2025-10-20 12:29:19.054797

val networkResponse = """{
  "args": {}, 
  "headers": {
    "Accept": "*/*", 
    "Accept-Encoding": "gzip, deflate", 
    "Host": "httpbin.org", 
    "User-Agent": "Python/3.12 aiohttp/3.12.15", 
    "X-Amzn-Trace-Id": "Root=1-68f62b1d-6f4c606140f1457a2d8f67a1"
  }, 
  "origin": "8.219.114.231", 
  "url": "https://httpbin.org/get"
}
"""

fun printResponse() {
    println("网络响应数据:")
    println(networkResponse)
}

// 调用示例
fun main() {
    printResponse()
}
