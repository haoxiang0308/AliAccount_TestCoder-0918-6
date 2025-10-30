import random
import string
import os

def generate_random_filename():
    # Generate a random name with 10 characters
    random_name = ''.join(random.choices(string.ascii_letters, k=10))
    return f"{random_name}.cs"

# Generate random filename
random_filename = generate_random_filename()
print(f"Generated random filename: {random_filename}")

# Read the original script content
with open('/workspace/MoveForwardScript.cs', 'r') as original_file:
    content = original_file.read()

# Write to the new file with random name
with open(f'/workspace/{random_filename}', 'w') as new_file:
    new_file.write(content)

print(f"Content copied to: /workspace/{random_filename}")