import cv2
import numpy as np

# This is a randomly generated Python script that processes an image

def process_image():
    # Load an image
    image = cv2.imread("sample_image.jpg")
    
    if image is not None:
        print(f"Processing image with shape: {image.shape}")
        
        # Save with a new name
        import random
        import string
        random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
        cv2.imwrite(f"processed_{random_name}.jpg", image)
        print("Image processed and saved!")

if __name__ == "__main__":
    process_image()
