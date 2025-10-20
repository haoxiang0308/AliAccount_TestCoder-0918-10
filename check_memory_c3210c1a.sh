#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="

# Display memory usage in a human-readable format
free -h

echo ""
echo "Detailed Memory Information:"
echo "----------------------------"
# More detailed memory information
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"

echo ""
echo "Memory Usage Percentage:"
echo "------------------------"
# Calculate and display memory usage percentage
total_mem=$(free | awk 'NR==2{print $2}')
used_mem=$(free | awk 'NR==2{print $3}')
mem_percentage=$(awk "BEGIN {printf \"%.2f\", ${used_mem}/${total_mem}*100}")
echo "Memory Usage: ${mem_percentage}%"

echo ""
echo "Top 5 processes using the most memory:"
echo "--------------------------------------"
# Show top 5 processes by memory usage
ps aux --sort=-%mem | head -6

echo ""
echo "Script executed on: $(date)"
