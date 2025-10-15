#!/bin/bash

# Function to display usage information
usage() {
    echo "Usage: $0 <source_directory> [destination_directory]"
    echo "  source_directory: The directory to backup"
    echo "  destination_directory: Where to store the backup (default: ./backups)"
    exit 1
}

# Check if source directory is provided
if [ -z "$1" ]; then
    echo "Error: Source directory not provided"
    usage
fi

SOURCE_DIR="$1"

# Set destination directory (default to ./backups if not provided)
DEST_DIR="${2:-./backups}"

# Check if source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory '$SOURCE_DIR' does not exist"
    exit 1
fi

# Create destination directory if it doesn't exist
mkdir -p "$DEST_DIR"

# Generate timestamp in YYYY-MM-DD_HH-MM-SS format
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Create destination backup folder with timestamp
BACKUP_DIR="$DEST_DIR/backup_$(basename "$SOURCE_DIR")_$TIMESTAMP"

# Create the backup directory
mkdir -p "$BACKUP_DIR"

echo "Starting backup of '$SOURCE_DIR' to '$BACKUP_DIR'..."

# Copy the directory contents to the backup location
cp -r "$SOURCE_DIR"/* "$BACKUP_DIR/" 2>/dev/null || true

# Also copy hidden files/directories if they exist
cp -r "$SOURCE_DIR"/.[^.]* "$BACKUP_DIR/" 2>/dev/null || true

# Check if the backup was successful
if [ -d "$BACKUP_DIR" ] && [ "$(ls -A "$BACKUP_DIR")" ]; then
    echo "Backup completed successfully!"
    echo "Backup location: $BACKUP_DIR"
else
    echo "Warning: Backup directory is empty or creation failed"
    exit 1
fi