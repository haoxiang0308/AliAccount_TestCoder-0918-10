#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Report"
echo "Generated on: $(date)"
echo "----------------------------------------"
free -h
echo "----------------------------------------"
echo "Detailed Memory Information:"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"