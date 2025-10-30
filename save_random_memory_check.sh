#!/bin/bash

# Generate a random filename with .sh extension
random_filename=$(mktemp --suffix=.sh)

# Write the memory checking script to the randomly named file
cat > "$random_filename" << 'EOF'
#!/bin/bash

# Function to check memory usage
check_memory_usage() {
    echo "Memory Usage Information:"
    echo "========================="
    
    # Display memory information using free command
    free -h
    
    echo ""
    echo "Detailed Memory Information:"
    echo "============================"
    
    # More detailed memory information
    cat /proc/meminfo | grep -E "(MemTotal|MemFree|MemAvailable|Buffers|Cached|SwapTotal|SwapFree)"
    
    echo ""
    echo "Memory Usage Percentage:"
    echo "========================"
    
    # Calculate and display memory usage percentage
    total_mem=$(free | awk 'NR==2{print $2}')
    used_mem=$(free | awk 'NR==2{print $3}')
    mem_percentage=$(awk "BEGIN {printf \"%.2f\", ($used_mem/$total_mem) * 100}")
    
    echo "Memory Usage: $mem_percentage%"
    
    # Extract integer part of percentage for comparison without bc
    mem_percentage_int=$(echo "$mem_percentage" | cut -d. -f1)
    
    # Alert if memory usage is high
    if [ "$mem_percentage_int" -gt 80 ]; then
        echo "WARNING: Memory usage is high!"
    fi
}

# Run the memory check function
check_memory_usage
EOF

echo "Memory checking script saved to: $random_filename"
chmod +x "$random_filename"

# Optionally, execute the script
echo ""
echo "Executing the memory check script:"
echo "=================================="
bash "$random_filename"