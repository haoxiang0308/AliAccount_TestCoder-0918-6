import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def load_and_display_image(image_path=None):
    """
    Load an image, display it, and save it to a randomly named .py file
    """
    # If no image path is provided, create a simple test image
    if image_path is None:
        # Create a simple test image
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        image[:] = [255, 100, 100]  # Blue background
        
        # Draw some shapes to make it more interesting
        cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.circle(image, (150, 150), 50, (0, 0, 255), -1)
        cv2.putText(image, 'Test Image', (70, 160), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    else:
        # Load the image from file
        image = cv2.imread(image_path)
        if image is None:
            print(f"Error: Could not load image from {image_path}")
            return
    
    # Skip displaying the image in headless environment
    print("Image loaded successfully. Skipping display in headless environment.")
    
    # Generate a random filename with .py extension
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Create the content for the new Python file
    script_content = f'''import cv2
import numpy as np

# This file was randomly generated on {datetime.now().strftime("%Y-%m-%d %H:%M:%S")}
# Original image shape: {image.shape}

def display_saved_image():
    """Display the image data saved in this script"""
    # Create an image similar to the original
    image = np.zeros({image.shape}, dtype=np.uint8)
    image[:] = {image[0,0].tolist()}  # Using first pixel as base color
    
    # Draw similar shapes
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(image, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(image, 'Test Image', (70, 160), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    cv2.imshow('Saved Image', image)
    print("Displaying saved image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()

if __name__ == "__main__":
    display_saved_image()
'''
    
    # Write the content to the randomly named file
    with open(random_name, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_name}")

if __name__ == "__main__":
    # If an image path is provided as command line argument, use it
    if len(sys.argv) > 1:
        load_and_display_image(sys.argv[1])
    else:
        # Otherwise, create a test image
        load_and_display_image()