# Dart 网络数据获取和保存程序

这个Dart程序演示了如何异步获取网络数据并将其保存到随机命名的.dart文件中。

## 功能

- 异步获取网络数据
- 生成随机文件名保存数据
- 错误处理机制

## 使用方法

1. 首先确保安装了Dart SDK
2. 在项目根目录运行以下命令安装依赖：
   ```bash
   dart pub get
   ```
3. 运行程序：
   ```bash
   dart network_data_fetcher.dart
   ```

## 代码说明

- `fetchAndSaveNetworkData` 函数：异步获取指定URL的数据并保存到随机命名的.dart文件
- 使用 http 包进行网络请求
- 使用 Random 类生成随机文件名
- 包含完整的错误处理

## 依赖

- `http: ^0.13.5`

## 示例

程序中包含了一个示例，从 JSONPlaceholder API 获取数据并保存。