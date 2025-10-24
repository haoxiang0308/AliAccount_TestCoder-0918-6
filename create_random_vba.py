import os
import random
import string
import shutil

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.vba"

def create_random_vba_file():
    # Path to the original macro file
    original_macro_path = "/workspace/format_excel_macro.vba"
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    random_file_path = f"/workspace/{random_filename}"
    
    # Copy the original macro to the new random filename
    shutil.copy2(original_macro_path, random_file_path)
    
    print(f"VBA macro saved to randomly named file: {random_file_path}")
    return random_file_path

if __name__ == "__main__":
    created_file = create_random_vba_file()