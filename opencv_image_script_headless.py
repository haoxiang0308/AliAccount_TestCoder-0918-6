import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.jpg'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Load an image from file
    image_path = '/workspace/test_image.jpg'
    
    # Check if the image file exists
    if not os.path.exists(image_path):
        print(f"Image file {image_path} does not exist.")
        return
    
    # Load the image using OpenCV
    image = cv2.imread(image_path)
    
    # Check if the image was loaded successfully
    if image is None:
        print(f"Failed to load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Since we're in a headless environment, we won't display the image in a window
    print("Image loaded (not displayed in window since this is a headless environment)")
    
    # Generate a random filename for saving
    random_filename = generate_random_filename('.jpg')
    save_path = f'/workspace/{random_filename}'
    
    # Save the image with the random filename
    success = cv2.imwrite(save_path, image)
    
    if success:
        print(f"Image saved successfully as: {save_path}")
    else:
        print(f"Failed to save image as: {save_path}")

if __name__ == "__main__":
    main()