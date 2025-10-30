#!/bin/bash

# Generate a random filename with .sh extension
random_filename="memory_check_$(date +%s)_$$.sh"

# Copy the memory check script to the randomly named file
cp /workspace/memory_check.sh /workspace/"$random_filename"

# Make the new file executable
chmod +x /workspace/"$random_filename"

echo "Memory check script has been saved to: /workspace/$random_filename"