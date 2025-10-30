import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 发起网络请求
    http.Response response = await http.get(Uri.parse(url));
    
    // 检查响应状态
    if (response.statusCode == 200) {
      String responseBody = response.body;
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 将数据保存到.dart文件
      File file = File(randomFileName);
      await file.writeAsString(responseBody);
      
      print('数据已保存到文件: $randomFileName');
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取网络数据时出错: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成8位随机字符作为文件名
  String randomString = List.generate(8, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}_data.dart';
}

/// 使用示例
void main() async {
  // 示例：获取一个JSON API的数据
  String url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String fileName = await fetchAndSaveNetworkData(url);
    print('成功保存数据到: $fileName');
  } catch (e) {
    print('操作失败: $e');
  }
}