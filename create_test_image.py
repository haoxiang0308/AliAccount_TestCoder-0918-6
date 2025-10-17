from PIL import Image
import numpy as np

# Create a simple test image
width, height = 300, 300
image_array = np.zeros((height, width, 3), dtype=np.uint8)

# Create a simple pattern
for i in range(height):
    for j in range(width):
        image_array[i, j] = [(i % 255), (j % 255), ((i+j) % 255)]

# Create PIL image and save it
img = Image.fromarray(image_array, 'RGB')
img.save('/workspace/test_image.jpg')
print("Test image created: /workspace/test_image.jpg")