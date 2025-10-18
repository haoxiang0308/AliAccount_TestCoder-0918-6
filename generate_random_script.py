import os
import random
import string
import shutil

# Read the original MySQL script
with open('/workspace/mysql_script.py', 'r') as original_file:
    script_content = original_file.read()

# Generate a random filename with .py extension
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
random_file_path = os.path.join('/workspace', random_filename)

# Write the content to the new random filename
with open(random_file_path, 'w') as random_file:
    random_file.write(script_content)

print(f"Python script with MySQL SELECT query has been saved to: {random_file_path}")