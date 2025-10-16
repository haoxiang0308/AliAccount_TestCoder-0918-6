import cv2
import numpy as np
import random
import string

# Load an image from file
image_path = 'sample_image.jpg'
image = cv2.imread(image_path)

# Check if image was loaded successfully
if image is None:
    print(f"Error: Could not load image from {image_path}")
else:
    print(f"Image loaded successfully with shape: {image.shape}")

    # Skip displaying the image since we're in a headless environment
    print("Image loaded (skipping display in headless environment)")
    
    # Generate a random filename for saving
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Failed to save image")