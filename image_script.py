import cv2
import numpy as np
import os

# Load an image from the current directory, assuming 'sample.jpg' exists.
# If not, we'll create a simple synthetic image.
image_path = 'sample.jpg'
if os.path.exists(image_path):
    image = cv2.imread(image_path)
    print(f"Loaded image from {image_path}")
else:
    print(f"Image {image_path} not found. Creating a sample image.")
    # Create a simple 300x300 BGR image with a rectangle
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green rectangle

# Display the image in a window
cv2.imshow('Loaded Image', image)
cv2.waitKey(0) # Wait for a key press
cv2.destroyAllWindows() # Close the window

# Save the (possibly modified) image to a new file with a random name
import random
import string
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.jpg'
cv2.imwrite(random_name, image)
print(f"Saved image to {random_name}")
