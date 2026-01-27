import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件
Future<void> fetchAndSaveData(String url) async {
  try {
    // 生成随机文件名（使用时间戳和随机数）
    final random = Random();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final fileName = 'data_$timestamp_${random.nextInt(10000)}.dart';
    
    print('正在从 $url 获取数据...');
    
    // 发起HTTP请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 解析响应数据
      final data = response.body;
      
      // 创建.dart文件内容格式
      final fileContent = '''// 自动生成的Dart数据文件
// 来源: $url
// 生成时间: ${DateTime.now()}

const String fetchedData = """$data""";

// 或者作为JSON解析
// import 'dart:convert';
// final jsonData = jsonDecode(fetchedData);
''';
      
      // 写入文件
      await File(fileName).writeAsString(fileContent, encoding: utf8);
      
      print('✓ 数据已成功保存到文件: $fileName');
      print('  文件大小: ${fileContent.length} 字符');
    } else {
      print('✗ 请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('✗ 发生错误: $e');
  }
}

/// 主函数示例
void main(List<String> arguments) async {
  // 使用示例
  final url = arguments.isNotEmpty 
      ? arguments[0] 
      : 'https://jsonplaceholder.typicode.com/posts/1';
  
  await fetchAndSaveData(url);
}