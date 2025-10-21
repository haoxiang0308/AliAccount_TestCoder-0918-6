import os
import random
import string
import shutil

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_randomly_named_script():
    """Create a copy of the API script with a random name"""
    source_file = "api_script_template.py"
    random_filename = generate_random_filename()
    
    # Copy the source file to the new random name
    shutil.copy(source_file, random_filename)
    
    print(f"Created randomly named script: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_randomly_named_script()