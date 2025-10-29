import cv2
import numpy as np
import random
import string

# Create a blank image (white background)
image = 255 * np.ones((300, 300, 3), dtype=np.uint8)

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
random_filename = f"{random_name}.jpg"

# Save the image with the random filename
cv2.imwrite(random_filename, image)
print(f"Image created and saved as: {random_filename}")