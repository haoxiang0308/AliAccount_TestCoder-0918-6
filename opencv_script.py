import cv2
import numpy as np
import random
import string

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it, and save the script to a randomly named .py file
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    
    # Wait for a key press and then close the window
    print("Press any key on the image window to close it...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    print(f"Image loaded and displayed successfully from {image_path}")

# Example usage
if __name__ == "__main__":
    # For this example, we'll try to load an image if provided
    # Note: In a real scenario, you'd specify the actual path to your image
    import sys
    if len(sys.argv) > 1:
        image_path = sys.argv[1]
    else:
        image_path = "example.jpg"  # Default placeholder
    
    load_and_display_image(image_path)