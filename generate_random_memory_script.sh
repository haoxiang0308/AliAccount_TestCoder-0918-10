#!/bin/bash

# 生成随机命名的内存检查脚本

# 生成随机文件名
random_filename="memory_check_$(date +%s%N).sh"

# 内存检查脚本内容
cat > "$random_filename" << 'EOF'
#!/bin/bash

# 检查系统内存使用情况的脚本

echo "系统内存使用情况报告"
echo "生成时间: $(date)"
echo "----------------------------------------"

# 显示总内存、已用内存和可用内存
echo "内存总览:"
free -h

echo ""
echo "----------------------------------------"
echo "详细内存信息:"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached|SwapTotal|SwapFree"

echo ""
echo "----------------------------------------"
echo "内存使用率最高的进程:"
ps aux --sort=-%mem | head -10

echo ""
echo "完成内存检查。"
EOF

# 设置脚本为可执行
chmod +x "$random_filename"

echo "已创建内存检查脚本: $random_filename"
echo "脚本已设置为可执行"