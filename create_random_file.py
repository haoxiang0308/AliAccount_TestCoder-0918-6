#!/usr/bin/env python3
"""
Script to copy the REST API script to a randomly named .py file
"""

import os
import random
import string
from shutil import copy2

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    source_file = "/workspace/rest_api_script.py"
    random_filename = generate_random_filename()
    destination_file = f"/workspace/{random_filename}"
    
    # Copy the source file to the destination with random name
    copy2(source_file, destination_file)
    print(f"REST API script copied to randomly named file: {destination_file}")

if __name__ == "__main__":
    main()