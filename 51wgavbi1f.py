import cv2
import numpy as np

# This file was randomly generated on 2025-10-21 12:34:44
# Original image shape: (300, 300, 3)

def display_saved_image():
    """Display the image data saved in this script"""
    # Create an image similar to the original
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    image[:] = [255, 100, 100]  # Using first pixel as base color
    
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
