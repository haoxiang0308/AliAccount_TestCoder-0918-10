#!/bin/bash

# 创建包含内存检查脚本的随机命名文件

# 生成随机文件名
random_filename="memory_check_$(date +%s%N).sh"

# 内存检查脚本内容
cat > "$random_filename" << 'EOF'
#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：AI助手
# 日期：$(date)

echo "系统内存使用情况报告"
echo "====================="
echo "生成时间: $(date)"
echo

# 显示内存使用情况
echo "内存使用详情："
free -h
echo

# 显示内存使用百分比
echo "内存使用百分比："
free | awk 'NR==2{printf "内存使用率: %.2f%%\n", $3*100/$2 }'

# 显示交换空间使用情况
echo
echo "交换空间使用情况："
free -h | grep -i swap

# 显示内存使用最多的前10个进程
echo
echo "内存使用最多的前10个进程："
ps aux --sort=-%mem | head -11

# 显示系统总内存
echo
echo "系统总物理内存："
cat /proc/meminfo | grep -i memtotal

echo
echo "报告生成完成。"
EOF

echo "内存检查脚本已保存到随机命名的文件: $random_filename"
echo "文件路径: $(pwd)/$random_filename"

# 使脚本可执行
chmod +x "$random_filename"