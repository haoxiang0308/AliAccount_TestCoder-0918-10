#!/bin/bash

# Generate a random name for the memory check script
RANDOM_NAME="memory_check_$(openssl rand -hex 6).sh"

# Create the script with memory checking commands
cat > "$RANDOM_NAME" << 'EOF'
#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h
echo ""
echo "Detailed Memory Information:"
cat /proc/meminfo | grep -E "(MemTotal|MemFree|MemAvailable|Buffers|Cached)"
echo ""
echo "Memory Usage Percentage:"
df -h | grep -E '^/dev/' | head -1
df -h | grep -E '^/dev/' | awk '{print $5 " used on " $1}'
EOF

# Make the generated script executable
chmod +x "$RANDOM_NAME"

echo "Created memory check script: $RANDOM_NAME"
echo "You can run it with: ./$RANDOM_NAME"