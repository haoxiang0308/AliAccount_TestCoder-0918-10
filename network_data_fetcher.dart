import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveData(String url, {String? directory}) async {
  try {
    print('开始获取网络数据: $url');
    
    // 获取网络数据
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    
    print('网络数据获取成功');
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String filePath = directory != null 
        ? '$directory/$randomFileName' 
        : randomFileName;
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(response.body);
    
    print('数据已保存到文件: $filePath');
    return filePath;
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}_data.dart';
}

/// 主函数示例
void main() async {
  // 示例：获取一个公共API的数据并保存
  try {
    // 使用JSONPlaceholder API作为示例
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath = await fetchAndSaveData(url);
    
    print('完成！数据已保存到: $savedFilePath');
  } catch (e) {
    print('主函数执行出错: $e');
  }
  
  // 您也可以使用其他URL
  try {
    String url = 'https://httpbin.org/json';
    String savedFilePath = await fetchAndSaveData(url, directory: '/workspace');
    
    print('第二个示例完成！数据已保存到: $savedFilePath');
  } catch (e) {
    print('第二个示例执行出错: $e');
  }
}