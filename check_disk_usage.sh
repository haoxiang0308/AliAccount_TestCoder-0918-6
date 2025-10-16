#!/bin/bash

# Get disk usage percentage (root filesystem)
usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than 80
if [ "$usage" -gt 80 ]; then
    echo "ALERT: Disk usage is at ${usage}%"
    # You could add more alerting mechanisms here like sending an email
else
    echo "Disk usage is at ${usage}% - OK"
fi