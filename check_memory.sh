#!/bin/bash

# Script to check system memory usage and save to a randomly named .sh file

# Function to check memory usage
check_memory() {
    echo "Memory Usage Information:"
    echo "========================="
    free -h
    echo ""
    echo "Detailed Memory Information:"
    echo "============================"
    cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"
    echo ""
    echo "Swap Information:"
    echo "================="
    swapon --show
    free -h | grep -i swap
}

# Generate a random filename with .sh extension
random_filename=$(mktemp --suffix=.sh)

# Execute the memory check and save output to the random file
{
    echo "# Memory usage report generated on: $(date)"
    echo ""
    check_memory
} > "$random_filename"

echo "Memory usage information has been saved to: $random_filename"
echo "File contents:"
echo "=============="
cat "$random_filename"