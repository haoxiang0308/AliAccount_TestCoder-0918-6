import cv2
import numpy as np

# Create a sample image with OpenCV
img = np.zeros((300, 300, 3), dtype=np.uint8)
img[:] = [255, 100, 0]  # Blue background

# Draw some shapes to make it more interesting
cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)  # Green rectangle
cv2.circle(img, (150, 150), 50, (0, 0, 255), -1)  # Red circle

# Save the sample image
cv2.imwrite('sample_image.jpg', img)
print("Sample image created: sample_image.jpg")