import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(ext="py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.{ext}"

def main():
    # Load an image from file
    image_path = "sample_image.jpg"  # Using the sample image we created
    
    if not os.path.exists(image_path):
        print(f"Image file {image_path} does not exist!")
        return
    
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press (0 means wait indefinitely)
    print("Press any key to close the image window and continue...")
    cv2.waitKey(0)
    
    # Close all OpenCV windows
    cv2.destroyAllWindows()
    
    # Generate a random filename for the saved image
    random_image_filename = generate_random_filename("jpg")
    
    # Save the image with the random filename
    success = cv2.imwrite(random_image_filename, image)
    
    if success:
        print(f"Image saved successfully as: {random_image_filename}")
    else:
        print(f"Failed to save image as: {random_image_filename}")

if __name__ == "__main__":
    main()