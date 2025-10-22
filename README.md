# Kotlin协程网络请求示例

此项目演示了如何使用Kotlin协程发起网络请求，并将结果保存到随机命名的.kt文件中。

## 文件说明

- `SimpleNetworkRequest.kt`: 主程序文件，包含使用协程发起网络请求的代码
- `NetworkRequestWithCoroutines.kt`: 另一个示例文件，使用模拟的网络请求

## 代码功能

1. 使用Kotlin协程发起HTTP请求
2. 将请求结果保存到随机命名的.kt文件中
3. 随机文件名格式为: `RandomFile_[UUID].kt`

## 运行说明

要运行此代码，您需要:

1. 安装Kotlin环境
2. 添加协程依赖: `org.jetbrains.kotlinx:kotlinx-coroutines-core`
3. 编译并运行代码

使用以下命令运行:

```bash
# 编译
kotlinc SimpleNetworkRequest.kt -cp "kotlinx-coroutines-core-jvm-1.6.4.jar:kotlin-stdlib-1.8.0.jar" -include-runtime -d SimpleNetworkRequest.jar

# 运行
java -jar SimpleNetworkRequest.jar
```

运行后，您将在 `/workspace` 目录下看到一个随机命名的 `.kt` 文件，其中包含网络请求的结果。