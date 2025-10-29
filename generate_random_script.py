import os
import random
import string
import shutil

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def copy_script_to_random_name():
    """Copy the API script to a randomly named .py file"""
    source_file = "api_script.py"
    random_filename = generate_random_filename()
    
    # Copy the file to the new random name
    shutil.copy(source_file, random_filename)
    
    print(f"API script copied to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    copy_script_to_random_name()