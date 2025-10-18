#!/bin/bash

# Function to create a backup of a directory with a timestamped folder name
backup_directory() {
    local source_dir="$1"
    local dest_base="$2"
    
    # Check if source directory is provided
    if [ -z "$source_dir" ]; then
        echo "Usage: backup_directory <source_directory> [destination_base]"
        echo "Example: backup_directory /path/to/source /path/to/backup/location"
        return 1
    fi
    
    # Set default destination if not provided
    if [ -z "$dest_base" ]; then
        dest_base="./backups"
    fi
    
    # Create destination base directory if it doesn't exist
    mkdir -p "$dest_base"
    
    # Generate timestamp in YYYY-MM-DD_HH-MM-SS format
    timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
    
    # Create destination folder with timestamp
    dest_folder="${dest_base}/backup_${timestamp}"
    
    # Create the backup directory
    mkdir -p "$dest_folder"
    
    # Perform the backup using rsync for efficiency
    if command -v rsync >/dev/null 2>&1; then
        echo "Creating backup of '$source_dir' to '$dest_folder' using rsync..."
        rsync -av --exclude='.DS_Store' "$source_dir/" "$dest_folder/" 
    else
        echo "Creating backup of '$source_dir' to '$dest_folder' using cp..."
        cp -r "$source_dir" "$dest_folder/"
    fi
    
    echo "Backup completed: $dest_folder"
}

# If script is run directly (not sourced), execute the backup function
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    if [ $# -eq 0 ]; then
        echo "Usage: $0 <source_directory> [destination_base]"
        echo "Example: $0 /home/user/documents /backups"
        exit 1
    fi
    
    backup_directory "$1" "$2"
fi