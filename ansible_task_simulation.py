#!/usr/bin/env python3
"""
This script simulates the Ansible task of copying a file with a random name.
"""
import shutil
import random
import string
import os

def generate_random_filename():
    """Generate a random filename"""
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"/tmp/copied_file_{random_part}.txt"

def copy_file_with_random_name(src_file, dest_dir="/tmp"):
    """Copy a file with a randomly generated name"""
    random_filename = generate_random_filename()
    
    # Copy the file
    shutil.copy2(src_file, random_filename)
    
    print(f"Original file: {src_file}")
    print(f"File copied to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    source_file = "/workspace/source_file.txt"
    
    if os.path.exists(source_file):
        copied_file = copy_file_with_random_name(source_file)
        print(f"Successfully copied {source_file} to {copied_file}")
    else:
        print(f"Source file {source_file} does not exist!")