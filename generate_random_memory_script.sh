#!/bin/bash

# Generate a random filename with .sh extension
random_filename="memory_check_$(openssl rand -hex 6).sh"

# Copy the memory check script to the randomly named file
cp /workspace/check_memory.sh /workspace/$random_filename

# Make the new file executable
chmod +x /workspace/$random_filename

echo "Memory check script saved to: $random_filename"