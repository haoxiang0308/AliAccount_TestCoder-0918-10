#!/bin/bash

# 生成随机文件名
random_name="memory_check_$(date +%s%N | sha256sum | head -c 8).sh"

# 内存检查脚本内容
cat > "/workspace/$random_name" << 'EOF'
#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：Assistant
# 日期：$(date +%Y-%m-%d)

echo "系统内存使用情况报告"
echo "====================="
echo "生成时间: $(date)"
echo ""

# 显示内存使用情况
echo "内存使用详情："
free -h
echo ""

# 显示内存使用百分比
echo "内存使用百分比："
MEM_USAGE=$(free | grep Mem | awk '{printf("%.2f%%", $3/$2 * 100.0)}')
echo "总内存使用率: $MEM_USAGE"
echo ""

# 如果安装了top命令，显示内存使用最多的进程
if command -v top >/dev/null 2>&1; then
    echo "内存使用最多的前5个进程："
    ps aux --sort=-%mem | head -6
    echo ""
fi

# 检查是否有内存使用率超过80%的警告
if (( $(echo "$MEM_USAGE > 80.00" | bc -l) )); then
    echo "警告: 内存使用率超过80%！"
elif (( $(echo "$MEM_USAGE > 90.00" | bc -l) )); then
    echo "严重警告: 内存使用率超过90%！"
else
    echo "内存使用情况正常。"
fi
EOF

# 使脚本可执行
chmod +x "/workspace/$random_name"

echo "内存检查脚本已创建并保存到: /workspace/$random_name"