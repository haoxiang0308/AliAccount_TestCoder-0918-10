import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveData(String url, {String? directory}) async {
  try {
    // 导入http库获取网络数据
    // 注意：在实际使用时，需要在pubspec.yaml中添加 http: ^x.x.x 依赖
    // 这里我们使用Dart的HttpClient作为示例
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    // 读取响应数据
    final responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    // 生成随机文件名
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    final randomFileName = StringBuffer();
    
    for (int i = 0; i < 10; i++) {
      randomFileName.write(chars[random.nextInt(chars.length)]);
    }
    
    final fileName = '${randomFileName.toString()}.dart';
    final filePath = directory != null ? '$directory/$fileName' : fileName;
    
    // 将数据写入文件
    final file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('数据已保存到: $filePath');
    return filePath;
  } catch (e) {
    print('获取或保存数据时出错: $e');
    rethrow;
  }
}

/// 使用http包的版本（需要在pubspec.yaml中添加http依赖）
/// 
/// 首先在pubspec.yaml中添加:
/// dependencies:
///   http: ^0.13.5
/// 
/// 然后导入:
/// import 'package:http/http.dart' as http;
Future<String> fetchAndSaveDataWithHttp(String url, {String? directory}) async {
  try {
    // 使用http包获取数据
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
      final random = Random();
      final randomFileName = StringBuffer();
      
      for (int i = 0; i < 10; i++) {
        randomFileName.write(chars[random.nextInt(chars.length)]);
      }
      
      final fileName = '${randomFileName.toString()}.dart';
      final filePath = directory != null ? '$directory/$fileName' : fileName;
      
      // 将数据写入文件
      final file = File(filePath);
      await file.writeAsString(response.body);
      
      print('数据已保存到: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取或保存数据时出错: $e');
    rethrow;
  }
}

// 示例使用
void main() async {
  // 示例1：使用HttpClient
  try {
    // 这里使用一个示例URL，实际使用时替换为真实URL
    final filePath = await fetchAndSaveData('https://httpbin.org/json');
    print('文件已创建: $filePath');
  } catch (e) {
    print('发生错误: $e');
  }
  
  // 示例2：使用http包（需要先运行 `dart pub get` 安装依赖）
  // 首先需要导入http包
  // import 'package:http/http.dart' as http;
  /*
  try {
    final filePath2 = await fetchAndSaveDataWithHttp('https://jsonplaceholder.typicode.com/posts/1');
    print('文件已创建: $filePath2');
  } catch (e) {
    print('发生错误: $e');
  }
  */
}