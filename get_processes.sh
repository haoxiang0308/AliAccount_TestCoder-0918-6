#!/bin/bash

# Script to get list of processes and save to a file with random name
processes=$(ps aux)
randomFileName=$(mktemp --suffix=.txt)
echo "$processes" > "$randomFileName"
echo "Process list saved to $randomFileName"