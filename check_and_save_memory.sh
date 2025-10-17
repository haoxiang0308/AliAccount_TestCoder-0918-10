#!/bin/bash

# Script to check system memory usage and save output to a randomly named file

# First, run the memory check script and save output to a random file
RANDOM_FILE="/workspace/memory_output_$(openssl rand -hex 6).txt"

echo "Memory Usage Information:" > "$RANDOM_FILE"
echo "=========================" >> "$RANDOM_FILE"
free -h >> "$RANDOM_FILE"

echo "" >> "$RANDOM_FILE"
echo "Detailed Memory Information:" >> "$RANDOM_FILE"
echo "============================" >> "$RANDOM_FILE"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached" >> "$RANDOM_FILE"

echo "" >> "$RANDOM_FILE"
echo "Memory Usage Percentage:" >> "$RANDOM_FILE"
echo "========================" >> "$RANDOM_FILE"
MEM_USAGE=$(free | grep Mem | awk '{printf("%.2f%%", $3/$2 * 100.0)}')
echo "Memory Usage: $MEM_USAGE" >> "$RANDOM_FILE"

echo "" >> "$RANDOM_FILE"
echo "Swap Information:" >> "$RANDOM_FILE"
echo "=================" >> "$RANDOM_FILE"
swapon --show >> "$RANDOM_FILE"
free -h | grep Swap >> "$RANDOM_FILE"

echo "Memory information saved to: $RANDOM_FILE"
echo "File contents:"
echo "=============="
cat "$RANDOM_FILE"