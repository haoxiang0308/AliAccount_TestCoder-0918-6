import random
import string
import shutil

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12)) + '.py'

# Copy the model to the random filename
shutil.copy('pytorch_binary_classifier.py', random_filename)

print(f"PyTorch binary classification model saved to: {random_filename}")

# Verify the file exists
import os
if os.path.exists(random_filename):
    print(f"File {random_filename} successfully created!")
    # Show the first few lines of the file
    with open(random_filename, 'r') as f:
        first_lines = ''.join([next(f) for _ in range(5)])
        print(f"\nFirst few lines of {random_filename}:")
        print(first_lines)
else:
    print(f"Error: File {random_filename} was not created.")