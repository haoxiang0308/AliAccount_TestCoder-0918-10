#!/bin/bash

# 检查是否安装了必要的工具
if ! command -v kotlin &> /dev/null; then
    echo "Kotlin未安装"
    exit 1
fi

if ! command -v java &> /dev/null; then
    echo "Java未安装"
    exit 1
fi

# 下载Kotlin协程库
echo "下载Kotlin协程库..."
if [ ! -d "lib" ]; then
    mkdir lib
fi

# 使用curl下载协程库（使用Maven中央仓库的镜像）
curl -L -o lib/kotlinx-coroutines-core-jvm-1.8.1.jar https://repo1.maven.org/maven2/org/jetbrains/kotlinx/kotlinx-coroutines-core-jvm/1.8.1/kotlinx-coroutines-core-jvm-1.8.1.jar

# 编译Kotlin文件
echo "编译Kotlin文件..."
kotlinc NetworkRequestExample.kt -cp lib/* -include-runtime -d NetworkRequestExample.jar

if [ $? -eq 0 ]; then
    echo "运行编译后的程序..."
    java -cp NetworkRequestExample.jar:lib/* NetworkRequestExampleKt
else
    echo "编译失败"
    exit 1
fi