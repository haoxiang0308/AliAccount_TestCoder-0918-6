import cv2
import numpy as np
import random
import string
import os

def random_filename(ext=".jpg"):
    """Generate a random filename with the given extension."""
    letters = string.ascii_lowercase + string.digits
    return ''.join(random.choice(letters) for i in range(10)) + ext

# Load an image from file
image_path = '/workspace/sample_image.jpg'
image = cv2.imread(image_path)

# Check if image is loaded successfully
if image is None:
    print(f"Error: Could not load image from {image_path}")
    exit()

print(f"Image loaded successfully with shape: {image.shape}")

# Skip displaying the image since we're in a headless environment
print("Skipping image display (headless environment)...")

# Generate a random filename for saving
random_name = random_filename(".jpg")
output_path = f'/workspace/{random_name}'

# Save the image with the random filename
success = cv2.imwrite(output_path, image)

if success:
    print(f"Image saved successfully as: {output_path}")
else:
    print("Error: Could not save image")

print("Script completed successfully!")