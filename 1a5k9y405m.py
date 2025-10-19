# Randomly generated Python script
import cv2
import numpy as np

# This script was randomly generated

def process_image():
    # Load and process image
    img = cv2.imread('sample_image.jpg')
    if img is not None:
        print("Processing image of shape:", img.shape)
        # Example processing: convert to grayscale
        gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
        print("Converted to grayscale")
    else:
        print("Could not load image")

if __name__ == "__main__":
    process_image()
