#!/bin/bash

# 生成随机文件名
random_name=$(cat /dev/urandom | tr -dc 'a-z' | fold -w 8 | head -n 1)
filename="${random_name}_network_response.kt"

echo "发起网络请求..."

# 使用curl发起网络请求
response=$(curl -s --max-time 15 https://jsonplaceholder.typicode.com/posts/1)

if [ $? -eq 0 ]; then
    echo "网络请求成功"
    
    # 创建Kotlin文件内容
    cat > "/workspace/$filename" << EOF
// 随机生成的网络请求响应文件
// 生成时间: $(date)

val networkResponse = \"\"\"$response\"\"\"

fun printResponse() {
    println("网络响应数据:")
    println(networkResponse)
}

// 调用示例
fun main() {
    printResponse()
}
EOF

    echo "网络请求完成，数据已保存到: /workspace/$filename"
    echo "文件内容:"
    cat "/workspace/$filename"
else
    echo "网络请求失败，创建包含错误信息的文件"
    
    # 创建包含错误信息的Kotlin文件
    cat > "/workspace/$filename" << EOF
// 随机生成的网络请求响应文件
// 生成时间: $(date)

val networkResponse = \"\"\"{\"error\": \"网络请求失败\", \"timestamp\": \"$(date)\"}\"\"\"

fun printResponse() {
    println("网络响应数据:")
    println(networkResponse)
}

// 调用示例
fun main() {
    printResponse()
}
EOF

    echo "已创建错误文件: /workspace/$filename"
fi