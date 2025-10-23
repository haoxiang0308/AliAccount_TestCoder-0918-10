#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h
echo ""
echo "Detailed Memory Information:"
echo "----------------------------"
cat /proc/meminfo
echo ""
echo "Memory Usage Percentage:"
echo "------------------------"
# Calculate and display memory usage percentage using awk instead of bc
total_mem=$(free | grep Mem | awk '{print $2}')
used_mem=$(free | grep Mem | awk '{print $3}')
if [ "$total_mem" -ne 0 ]; then
    mem_percentage=$(awk -v used="$used_mem" -v total="$total_mem" 'BEGIN { printf "%.2f", (used * 100) / total }')
    echo "Memory Usage: ${mem_percentage}%"
else
    echo "Memory Usage: Unable to calculate"
fi