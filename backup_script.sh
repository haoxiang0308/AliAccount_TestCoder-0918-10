#!/bin/bash

# Script to create a backup of a file with a random name

# Check if a file argument is provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <file_to_backup>"
    exit 1
fi

# Original file to backup
original_file="$1"

# Check if the original file exists
if [ ! -f "$original_file" ]; then
    echo "Error: File '$original_file' does not exist."
    exit 1
fi

# Generate a random filename using timestamp and random characters
random_name="backup_$(date +%s%N | sha256sum | head -c 12).${original_file##*.}"

# Create the backup
cp "$original_file" "$random_name"

# Check if the backup was successful
if [ $? -eq 0 ]; then
    echo "Backup created successfully: $random_name"
else
    echo "Error: Failed to create backup."
    exit 1
fi