#!/bin/bash

# Function to create a backup of a file with a random name
create_backup() {
    local source_file="$1"
    
    # Check if source file is provided
    if [[ -z "$source_file" ]]; then
        echo "Error: No source file specified."
        echo "Usage: $0 <source_file>"
        exit 1
    fi
    
    # Check if source file exists
    if [[ ! -f "$source_file" ]]; then
        echo "Error: Source file '$source_file' does not exist."
        exit 1
    fi
    
    # Generate a random filename for the backup
    # Using random string with timestamp to ensure uniqueness
    local random_name="backup_$(date +%s)_${RANDOM}.bak"
    
    # Create the backup
    cp "$source_file" "$random_name"
    
    if [[ $? -eq 0 ]]; then
        echo "Backup created successfully: $random_name"
        echo "Original file: $source_file"
        echo "Backup location: $(pwd)/$random_name"
    else
        echo "Error: Failed to create backup."
        exit 1
    fi
}

# Call the function with the provided argument
create_backup "$1"