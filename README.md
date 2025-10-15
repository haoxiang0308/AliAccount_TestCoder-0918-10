# Kotlin协程网络请求示例

这个项目演示了如何使用Kotlin协程发起网络请求并将结果保存到随机命名的.kt文件中。

## 文件说明

- `network_request.kt` - 主要的Kotlin脚本，包含协程网络请求逻辑
- `build.gradle.kts` - Gradle构建文件，包含协程依赖

## 运行说明

要运行此示例，您需要:

1. 安装Kotlin和Gradle
2. 在项目目录中运行:
   ```bash
   gradle run
   ```
   
或者使用Kotlin编译器直接运行:
   ```bash
   kotlinc -cp ".:kotlinx-coroutines-core.jar" network_request.kt -include-runtime -d network_request.jar
   java -jar network_request.jar
   ```

## 依赖项

此项目使用了以下依赖:
- Kotlin标准库
- Kotlin协程库 (`kotlinx-coroutines-core`)