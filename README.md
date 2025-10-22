# 网络数据获取与保存工具

这个Dart程序包含异步函数，用于获取网络数据并将其保存到随机命名的.dart文件中。

## 文件说明

- `network_fetcher.dart`: 包含主要功能的Dart源代码
- `pubspec.yaml`: Dart项目的依赖配置文件

## 功能特性

1. **异步网络请求**: 使用Dart的HttpClient或http包获取网络数据
2. **随机文件命名**: 生成随机的.dart文件名来保存数据
3. **错误处理**: 包含适当的错误处理机制
4. **灵活的保存位置**: 可选择保存到指定目录或当前目录

## 使用方法

1. 确保已安装Dart SDK
2. 运行以下命令获取依赖:
   ```bash
   dart pub get
   ```
3. 运行程序:
   ```bash
   dart network_fetcher.dart
   ```

## 代码结构

`network_fetcher.dart`文件包含两个主要函数：

- `fetchAndSaveData(String url, {String? directory})`: 使用HttpClient获取数据并保存
- `fetchAndSaveDataWithHttp(String url, {String? directory})`: 使用http包获取数据并保存（需要添加依赖）

两个函数都支持可选的目录参数，可以指定保存文件的位置。

## 注意事项

- 在使用http包版本前，需要先在项目中添加依赖
- 网络请求可能因网络状况或目标服务器问题而失败
- 随机生成的文件名由10个随机字符组成