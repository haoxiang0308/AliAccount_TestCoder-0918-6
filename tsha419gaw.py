import cv2
import numpy as np

# Load and display the saved image
image = cv2.imread('tsha419gaw.png')

if image is not None:
    print("Displaying saved image.")
    # In a headless environment, we'll just print info about the image instead of displaying it
    print(f"Image shape: {image.shape}")
    print(f"Image dtype: {image.dtype}")
else:
    print("Could not load the image.")
