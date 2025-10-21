import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def main():
    # Create a simple test image since we can't display in this environment
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)
    cv2.putText(image, 'Test Image', (90, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    print("Created a test image.")

    # Instead of displaying, we'll just save the image
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    output_image_path = f"displayed_image_{timestamp}.jpg"
    success = cv2.imwrite(output_image_path, image)
    if success:
        print(f"Saved test image to {output_image_path}")
    else:
        print("Failed to save the image")

    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the script to the randomly named .py file
    script_content = '''import cv2
import numpy as np
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"''' + '{random_string}' + '''.py"

def main():
    # Load an image (using a placeholder - in real usage, you'd specify an actual image path)
    # For demonstration purposes, we'll create a simple image if no image is provided
    import sys
    if len(sys.argv) > 1:
        image_path = sys.argv[1]
        image = cv2.imread(image_path)
        if image is None:
            print(f"Error: Could not load image from {image_path}")
            # Create a simple test image instead
            image = np.zeros((300, 300, 3), dtype=np.uint8)
            cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)
            cv2.putText(image, 'Test Image', (90, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
            print("Created a test image instead.")
        else:
            print(f"Loaded image from {image_path} with shape {image.shape}")
    else:
        # Create a simple test image
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)
        cv2.putText(image, 'Test Image', (90, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        print("Created a test image.")

    # Instead of displaying (since we're in a headless environment), we'll save the image
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    output_image_path = f"processed_image_{timestamp}.jpg"
    success = cv2.imwrite(output_image_path, image)
    if success:
        print(f"Saved processed image to {output_image_path}")
    else:
        print("Failed to save the image")

    # Generate a random filename for a new script
    random_filename = generate_random_filename()
    
    # Save a simple script to the randomly named .py file
    simple_script_content = """import cv2
import numpy as np
from datetime import datetime

# Simple image processing script
image = np.zeros((200, 200, 3), dtype=np.uint8)
cv2.rectangle(image, (50, 50), (150, 150), (255, 0, 0), -1)
cv2.putText(image, 'Hello', (70, 100), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
output_path = f"hello_image_{timestamp}.jpg"
cv2.imwrite(output_path, image)
print(f"Created and saved hello image to {output_path}")
"""
    
    with open(random_filename, 'w') as f:
        f.write(simple_script_content)
    
    print(f"Saved a simple image script to {random_filename}")

if __name__ == "__main__":
    main()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Saved the image processing script to {random_filename}")

if __name__ == "__main__":
    main()