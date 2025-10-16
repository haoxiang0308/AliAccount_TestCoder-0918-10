import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用http包发起GET请求
    http.Response response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      // 获取响应数据
      String responseBody = response.body;
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 将数据保存到.dart文件
      File file = File('/workspace/$randomFileName');
      await file.writeAsString(responseBody);
      
      print('数据已保存到: $randomFileName');
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  String randomString = '';
  
  // 生成8个字符的随机字符串
  for (int i = 0; i < 8; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return '${randomString}_data.dart';
}

void main() async {
  // 示例：获取JSONPlaceholder的API数据
  String url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String fileName = await fetchAndSaveNetworkData(url);
    print('成功获取数据并保存到文件: $fileName');
  } catch (e) {
    print('操作失败: $e');
  }
}