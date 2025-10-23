import os
import random
import string
import shutil

def generate_random_filename(extension='php'):
    """Generate a random filename with the given extension"""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_string + '.' + extension

# Source file
source_file = os.path.join(os.getcwd(), 'form_handler.php')

# Check if source file exists
if not os.path.exists(source_file):
    print(f"Source file does not exist: {source_file}")
    exit(1)

# Generate a random filename
random_filename = generate_random_filename('php')
destination_file = os.path.join(os.getcwd(), random_filename)

# Copy the file
try:
    shutil.copy2(source_file, destination_file)
    print(f"Form handler script copied successfully to: {random_filename}")
    print(f"Full path: {destination_file}")
except Exception as e:
    print(f"Error copying file: {e}")