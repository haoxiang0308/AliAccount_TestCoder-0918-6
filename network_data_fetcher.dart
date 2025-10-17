import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 获取网络数据并保存到随机命名的.dart文件中的异步函数
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    // 使用 http 包执行网络请求
    http.Response response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data. Status code: ${response.statusCode}');
    }
    
    // 获取响应体
    String responseBody = response.body;
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 确定保存目录
    String saveDirectory = directory ?? Directory.current.path;
    
    // 创建完整的文件路径
    String filePath = '$saveDirectory/$randomFileName.dart';
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $filePath');
    return filePath;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  StringBuffer buffer = StringBuffer();
  for (int i = 0; i < 10; i++) {
    buffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return buffer.toString();
}

/// 使用示例
Future<void> main() async {
  try {
    // 示例：获取 JSONPlaceholder API 的数据
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String filePath = await fetchAndSaveNetworkData(url);
    print('完成！数据已保存到: $filePath');
  } catch (e) {
    print('主函数执行失败: $e');
  }
}