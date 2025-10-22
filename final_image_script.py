import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(ext="py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.{ext}"

# Load an image
image_path = "sample_image.jpg"
image = cv2.imread(image_path)

if image is not None:
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Instead of displaying in a headless environment, we'll just confirm it loaded
    print("Image loaded (skipping display in headless environment)")
    
    # Create a simple Python script with OpenCV functionality
    script_content = f'''
# Randomly generated Python script
import cv2
import numpy as np

# Load and process the image
image = cv2.imread("{image_path}")
if image is not None:
    print("Image processing script executed successfully!")
    # Save a modified version
    gray_image = cv2.cvtColor(image, cv2.COLOR_BGR2GRAY)
    cv2.imwrite("processed_image.jpg", gray_image)
    print("Processed image saved as processed_image.jpg")
else:
    print("Could not load image for processing")
'''
    
    # Generate random .py filename and save the script
    random_py_file = generate_random_filename("py")
    with open(random_py_file, 'w') as f:
        f.write(script_content)
    
    print(f"Created new Python script: {random_py_file}")
else:
    print("Could not load the image file")