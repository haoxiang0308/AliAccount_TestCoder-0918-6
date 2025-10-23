#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Report - $(date)"
echo "=================================="
free -h
echo ""
echo "Detailed Memory Information:"
cat /proc/meminfo | grep -E "(MemTotal|MemFree|MemAvailable|Buffers|Cached)"