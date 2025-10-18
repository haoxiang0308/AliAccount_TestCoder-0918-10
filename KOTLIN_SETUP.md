# Kotlin协程网络请求示例设置说明

要运行 NetworkRequestExample.kt 文件，您需要设置Kotlin开发环境并添加必要的依赖。

## 1. 安装Kotlin

```bash
# 安装SDKMAN (如果尚未安装)
curl -s "https://get.sdkman.io" | bash
source "$HOME/.sdkman/bin/sdkman-init.sh"

# 使用SDKMAN安装Kotlin
sdk install kotlin
```

或者使用包管理器：
```bash
# Ubuntu/Debian
sudo snap install kotlin --classic

# macOS
brew install kotlin
```

## 2. 创建项目并添加依赖

如果要运行完整的网络请求示例，需要创建一个Gradle或Maven项目并添加协程依赖：

### Gradle (build.gradle.kts)
```kotlin
plugins {
    kotlin("jvm") version "1.9.10"
}

repositories {
    mavenCentral()
}

dependencies {
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.7.3")
}
```

### Maven (pom.xml)
```xml
<dependencies>
    <dependency>
        <groupId>org.jetbrains.kotlinx</groupId>
        <artifactId>kotlinx-coroutines-core</artifactId>
        <version>1.7.3</version>
    </dependency>
</dependencies>
```

## 3. 对于实际网络请求

要进行实际的网络请求，可以使用以下库之一：
- `kotlinx.coroutines` 配合 `java.net.http.HttpClient`
- `Ktor` 客户端库
- `OkHttp` 配合协程

示例使用Ktor客户端：
```kotlin
// 添加依赖: implementation("io.ktor:ktor-client-core:2.3.5")
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*

val client = HttpClient()
val response = client.get("https://api.github.com/users/octocat")
```

## 4. 运行示例

编译并运行:
```bash
kotlinc NetworkRequestExample.kt -include-runtime -d NetworkRequestExample.jar
kotlin NetworkRequestExample.jar
```

这将执行网络请求并生成一个随机命名的.kt文件，其中包含请求结果。