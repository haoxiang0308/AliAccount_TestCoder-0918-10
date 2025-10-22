# Dart 网络数据获取程序

这个程序演示了如何使用Dart异步函数获取网络数据并将其保存到随机命名的.dart文件中。

## 文件结构

- `pubspec.yaml` - 项目依赖配置文件
- `bin/network_fetcher.dart` - 主程序文件，包含异步网络请求和文件保存功能

## 功能特点

1. 使用 `http` 包进行异步网络请求
2. 生成随机文件名保存数据
3. 错误处理机制
4. 支持任意URL的数据获取

## 安装和运行

1. 首先安装Dart SDK:
   ```bash
   # 在 Ubuntu/Debian 上
   sudo apt-get update
   sudo apt-get install dart

   # 或使用 snap
   sudo snap install dart

   # 或使用官方安装脚本
   curl https://dl-ssl.google.com/linux/linux_signing_key.pub | sudo gpg --dearmor -o /usr/share/keyrings/dart.gpg
   echo 'deb [signed-by=/usr/share/keyrings/dart.gpg arch=amd64] https://storage.googleapis.com/download.dartlang.org/linux/debian stable main' | sudo tee /etc/apt/sources.list.d/dart.list
   sudo apt-get update
   sudo apt-get install dart
   ```

2. 获取依赖包:
   ```bash
   cd /workspace
   dart pub get
   ```

3. 运行程序:
   ```bash
   dart run bin/network_fetcher.dart
   ```

## 代码说明

`bin/network_fetcher.dart` 文件包含以下主要功能：

- `fetchNetworkDataAndSave(url)` - 异步函数，获取指定URL的数据并保存到随机命名的.dart文件
- `_generateRandomFileName()` - 生成随机的.dart文件名
- `main()` - 主函数，演示如何使用上述函数

程序会从 `https://jsonplaceholder.typicode.com/users` 获取示例数据并保存到随机命名的文件中。