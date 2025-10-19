import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(ext='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

def main():
    # Load an image (we'll create a sample image since we don't know if a specific image exists)
    # Create a sample image if no image is available
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 0]  # Blue color background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    print("Created sample image...")
    
    # Since we might be in a headless environment, we'll skip displaying the image
    # and just save it to a file instead
    temp_image_filename = "temp_sample_image.jpg"
    cv2.imwrite(temp_image_filename, sample_image)
    print(f"Sample image saved as {temp_image_filename}")
    
    # Generate a random filename
    random_filename = generate_random_filename('.py')
    
    # Save the script to the randomly named file
    script_content = '''import cv2
import numpy as np

def main():
    # Load an image (we'll create a sample image since we don't know if a specific image exists)
    # Create a sample image if no image is available
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 0]  # Blue color background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    print("Created sample image...")
    
    # Since we might be in a headless environment, we'll skip displaying the image
    # and just save it to a file instead
    temp_image_filename = "temp_sample_image.jpg"
    cv2.imwrite(temp_image_filename, sample_image)
    print(f"Sample image saved as {temp_image_filename}")

if __name__ == "__main__":
    main()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to {random_filename}")

if __name__ == "__main__":
    main()