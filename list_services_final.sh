#!/bin/bash
# Script to simulate listing running services and save to a file with random name
# This mimics the PowerShell Get-Service | Where-Object {$_.Status -eq "Running"} functionality

# Generate a random filename
random_filename=$(mktemp --suffix=.txt)

# List running processes (simulating services)
echo "Running processes (simulating services):" > "$random_filename"
ps aux --no-headers | head -20 >> "$random_filename"

echo "Services saved to: $random_filename"