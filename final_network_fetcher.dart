import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 获取网络数据并保存到随机命名的.dart文件中的异步函数
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 创建HttpClient实例
    HttpClient client = HttpClient();
    
    // 发起网络请求
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    HttpClientResponse response = await request.close();
    
    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    
    // 关闭客户端
    client.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据写入.dart文件
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已保存到文件: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('获取或保存数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  var random = Random();
  String chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '/workspace/${randomString}.dart';
}

/// 示例用法
void main() async {
  try {
    // 使用示例URL，您可以替换为任何有效的URL
    String url = 'https://httpbin.org/json'; // 这是一个返回JSON的测试API
    
    String fileName = await fetchAndSaveNetworkData(url);
    print('成功保存数据到: $fileName');
  } catch (e) {
    print('执行失败: $e');
  }
}