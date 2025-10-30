#!/bin/bash

# This script simulates the PowerShell request by listing running services
# and saving to a file with a random name

# Generate a random filename
RANDOM_FILENAME="services_$(date +%s%N | cut -b10-17).txt"

# List running processes (services) using ps command
# This is an alternative approach since systemctl is not available
ps aux --no-headers | grep -v grep | head -20 > "$RANDOM_FILENAME"

echo "Running processes have been saved to $RANDOM_FILENAME"
ls -la "$RANDOM_FILENAME"
cat "$RANDOM_FILENAME"