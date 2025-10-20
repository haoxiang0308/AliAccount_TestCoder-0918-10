#!/bin/bash

# 生成随机文件名
random_name=$(openssl rand -hex 8)

# 获取内存使用情况
memory_info=$(free -h)

# 将内存使用情况保存到随机命名的文件中
echo "$memory_info" > "/workspace/${random_name}.txt"

echo "内存使用情况已保存到文件: ${random_name}.txt"