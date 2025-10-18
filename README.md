# Kotlin协程网络请求示例

此项目演示了如何使用Kotlin协程发起网络请求，并将响应结果保存到随机命名的.kt文件中。

## 代码说明

`kotlin_network_request_demo.kt` 文件包含了完整的实现：

1. 使用 `kotlinx.coroutines` 库进行协程操作
2. 使用 `ktor-client` 发起HTTP请求
3. 生成随机文件名并保存响应结果到.kt文件

## 依赖项

此代码需要以下依赖项：
- `kotlinx-coroutines-core`
- `ktor-client-core`
- `ktor-client-cio`
- `ktor-client-content-negotiation`
- `ktor-serialization-kotlinx-json`

## 功能特点

- 使用 `runBlocking` 启动协程作用域
- 通过 `HttpClient` 发起GET请求
- 使用 `UUID.randomUUID()` 生成随机文件名
- 将网络请求结果保存到随机命名的.kt文件中
- 包含错误处理和资源清理

## 使用方法

要运行此代码，您需要：
1. 配置包含上述依赖项的Kotlin项目
2. 编译并运行代码
3. 检查生成的随机命名.kt文件

由于当前环境资源限制，代码已创建但未实际运行，以展示实现方案。