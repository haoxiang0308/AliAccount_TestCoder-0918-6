
# Randomly generated Python script
import cv2
import numpy as np

# Load and process the image
image = cv2.imread("sample_image.jpg")
if image is not None:
    print("Image processing script executed successfully!")
    # Save a modified version
    gray_image = cv2.cvtColor(image, cv2.COLOR_BGR2GRAY)
    cv2.imwrite("processed_image.jpg", gray_image)
    print("Processed image saved as processed_image.jpg")
else:
    print("Could not load image for processing")
