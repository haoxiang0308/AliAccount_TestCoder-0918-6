#!/bin/bash

# Function to check memory usage
check_memory_usage() {
    echo "Memory Usage Report - $(date)"
    echo "=================================="
    
    # Display memory information using free command
    free -h
    
    echo ""
    echo "Detailed Memory Information:"
    echo "------------------------------"
    
    # Display more detailed memory information
    cat /proc/meminfo | grep -E "(MemTotal|MemFree|MemAvailable|Buffers|Cached|SwapTotal|SwapFree)" | while read line; do
        echo "$line"
    done
    
    echo ""
    echo "Top 10 processes by memory usage:"
    echo "----------------------------------"
    # Show top 10 processes by memory usage
    ps aux --sort=-%mem | head -11
}

# Call the function
check_memory_usage