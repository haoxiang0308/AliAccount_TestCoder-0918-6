import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中的函数
Future<void> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    print('开始从 $url 获取数据...');
    
    // 使用http包发送GET请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    
    final responseBody = response.body;
    
    print('成功获取数据，长度: ${responseBody.length} 字符');
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(100000)}.dart';
    final targetDirectory = directory ?? Directory.current.path;
    final filePath = '$targetDirectory/$randomFileName';
    
    // 将数据保存到随机命名的.dart文件中
    final file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('数据已保存到: $filePath');
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 使用示例
void main() async {
  // 示例：获取JSONPlaceholder API的数据
  await fetchAndSaveNetworkData('https://jsonplaceholder.typicode.com/posts/1');
  
  // 示例：指定保存目录
  // await fetchAndSaveNetworkData('https://jsonplaceholder.typicode.com/users', 
  //                              directory: '/workspace/output');
}