# Dart 网络数据获取和保存工具

这个项目包含一个Dart程序，可以异步获取网络数据并将其保存到随机命名的.dart文件中。

## 文件说明

- `network_data_fetcher.dart`: 主要的Dart程序，包含异步获取网络数据的函数
- `pubspec.yaml`: Dart项目的依赖配置文件

## 功能特点

1. 异步网络请求
2. 随机文件名生成
3. 网络数据保存到.dart文件
4. 错误处理机制

## 使用方法

1. 安装Dart SDK
2. 在项目目录下运行以下命令获取依赖：
   ```bash
   dart pub get
   ```

3. 运行程序：
   ```bash
   dart run network_data_fetcher.dart
   ```

## 代码说明

`fetchAndSaveNetworkData` 函数是核心功能：
- 接收一个URL参数
- 异步发起HTTP GET请求
- 如果请求成功，将响应内容保存到随机命名的.dart文件中
- 返回保存文件的路径

随机文件名生成函数 `_generateRandomFileName` 会创建一个以 "data_" 开头、后跟10个随机字符的文件名。

## 依赖

项目依赖 `http` 包来处理HTTP请求。该包在 `pubspec.yaml` 中已声明。

## 示例

程序中包含了使用 JSONPlaceholder API 的示例，获取用户数据并保存。