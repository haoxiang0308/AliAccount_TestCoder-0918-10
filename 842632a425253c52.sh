#!/bin/bash

# Script to check disk usage and alert if over 80%

# Get the disk usage percentage (only the number)
usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than 80
if [ "$usage" -gt 80 ]; then
    echo "ALERT: Disk usage is at ${usage}%!"
    echo "Please clean up some disk space."
    # Optionally, you could send an email or log this to a file
else
    echo "Disk usage is at ${usage}%, which is within acceptable limits."
fi

exit 0