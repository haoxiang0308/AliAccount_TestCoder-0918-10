import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 获取网络数据并保存到随机命名的.dart文件中的异步函数
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用http包获取网络数据
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      final responseBody = response.body;
      
      // 生成随机文件名
      final random = Random();
      final randomFileName = 'data_${random.nextInt(1000000)}.dart';
      final filePath = '/workspace/$randomFileName';
      
      // 创建.dart文件并写入数据
      final file = File(filePath);
      await file.writeAsString(
        '// 网络数据获取结果\n'
        '// 来源: $url\n'
        '// 获取时间: ${DateTime.now()}\n\n'
        'const networkData = r\'\'\'\n'
        '$responseBody\n'
        '\'\'\';\n',
      );
      
      print('数据已保存到文件: $randomFileName');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取网络数据时出错: $e');
    rethrow;
  }
}

/// 使用示例
void main() async {
  try {
    // 示例：获取JSONPlaceholder API的数据
    final filePath = await fetchAndSaveNetworkData('https://jsonplaceholder.typicode.com/posts/1');
    print('文件已创建在: $filePath');
  } catch (e) {
    print('执行失败: $e');
  }
}