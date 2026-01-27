#!/bin/bash

# Set threshold (in percentage)
THRESHOLD=80

# Get current disk usage of root filesystem
CURRENT_USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if disk usage exceeds threshold
if [ "$CURRENT_USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage is at ${CURRENT_USAGE}% (threshold: ${THRESHOLD}%)"
    # Optional: Send email notification
    # echo "Disk usage alert: ${CURRENT_USAGE}%" | mail -s "Disk Usage Alert" admin@example.com
else
    echo "OK: Disk usage is at ${CURRENT_USAGE}%"
fi
