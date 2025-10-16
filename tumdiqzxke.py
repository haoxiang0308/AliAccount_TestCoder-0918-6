import cv2
import numpy as np

# Load an image
image_path = "sample_image.jpg"
image = cv2.imread(image_path)

if image is not None:
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Optionally save the image again with a different name
    output_path = "output_image.jpg"
    cv2.imwrite(output_path, image)
    print(f"Image saved as {output_path}")
else:
    print("Could not load the image")
