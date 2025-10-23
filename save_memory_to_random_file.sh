#!/bin/bash

# Generate a random filename
random_filename="memory_output_$(date +%s%N).sh"

# Run the memory check script and save output to the random filename
/workspace/memory_check_script.sh > "$random_filename"

echo "Memory information saved to: $random_filename"