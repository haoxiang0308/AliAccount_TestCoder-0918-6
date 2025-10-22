import cv2
import numpy as np

# Create a sample image with OpenCV
image = np.zeros((300, 300, 3), dtype=np.uint8)
# Draw a colored rectangle
cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)
# Draw some text
cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Save the sample image
cv2.imwrite('sample_image.jpg', image)
print("Sample image created: sample_image.jpg")