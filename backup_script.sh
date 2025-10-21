#!/bin/bash

# Function to create a backup of a file with a random name
create_backup() {
    local source_file="$1"
    
    # Check if source file is provided
    if [ -z "$source_file" ]; then
        echo "Usage: $0 <file_to_backup>"
        exit 1
    fi
    
    # Check if the source file exists
    if [ ! -f "$source_file" ]; then
        echo "Error: File '$source_file' does not exist."
        exit 1
    fi
    
    # Generate a random name for the backup
    local backup_name="backup_$(date +%s)_$$"
    
    # Create the backup
    cp "$source_file" "$backup_name"
    
    echo "Backup created: $backup_name"
}

# Call the function with the provided argument
create_backup "$1"