#!/bin/bash

# Script to check disk usage and alert if over 80%

# Get the disk usage percentage (taking only the root filesystem)
usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than 80
if [ "$usage" -gt 80 ]; then
    echo "ALERT: Disk usage is ${usage}% which is over 80%!"
    # You can customize the alert method here (email, logging, etc.)
else
    echo "Disk usage is ${usage}% - within acceptable range."
fi

exit 0