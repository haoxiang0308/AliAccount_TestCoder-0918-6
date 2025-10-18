#!/bin/bash

# Script to check system memory usage and save it to a randomly named file

# Generate a random filename with .sh extension
random_filename="memory_report_$(date +%s)_$$.sh"

echo "Memory Usage Information:" > "$random_filename"
echo "=========================" >> "$random_filename"
free -h >> "$random_filename"
echo "" >> "$random_filename"
echo "Detailed Memory Information:" >> "$random_filename"
echo "============================" >> "$random_filename"
cat /proc/meminfo >> "$random_filename"

echo "Memory usage information saved to: $random_filename"