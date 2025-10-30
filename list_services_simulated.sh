#!/bin/bash
# Script to simulate listing running services and save to a file with random name
# This mimics the PowerShell Get-Service | Where-Object {$_.Status -eq "Running"} functionality

# Generate a random filename
random_filename=$(mktemp --suffix=.txt)

# Try to get running services depending on the system
if command -v systemctl >/dev/null 2>&1; then
    # For systemd-based systems
    echo "Running services:" > "$random_filename"
    systemctl list-units --type=service --state=running | grep -v "LOAD   ACTIVE SUB" >> "$random_filename"
elif command -v service >/dev/null 2>&1; then
    # For systems using service command
    echo "Running services:" > "$random_filename"
    service --status-all 2>/dev/null | grep "+" >> "$random_filename"
else
    # Fallback - list running processes that might be services
    echo "Running processes (simulating services):" > "$random_filename"
    ps aux --no-headers | head -20 >> "$random_filename"
fi

echo "Services saved to: $random_filename"