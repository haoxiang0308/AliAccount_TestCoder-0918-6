import cv2
import numpy as np
import os
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def main():
    # Create a simple test image
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)
    cv2.putText(image, 'Test Image', (90, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    print("Created a test image.")

    # Save the image
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    output_image_path = f"test_image_{timestamp}.jpg"
    success = cv2.imwrite(output_image_path, image)
    if success:
        print(f"Saved test image to {output_image_path}")
    else:
        print("Failed to save the image")

    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Content for the randomly named Python file
    script_content = '''import cv2
import numpy as np
from datetime import datetime

def main():
    # Create a simple test image
    image = np.zeros((200, 200, 3), dtype=np.uint8)
    cv2.rectangle(image, (50, 50), (150, 150), (255, 0, 0), -1)
    cv2.putText(image, 'Hello', (70, 100), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

    # Save the image
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    output_path = f"hello_image_{timestamp}.jpg"
    success = cv2.imwrite(output_path, image)
    if success:
        print(f"Created and saved hello image to {output_path}")
    else:
        print("Failed to save the image")

if __name__ == "__main__":
    main()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Saved the image processing script to {random_filename}")

if __name__ == "__main__":
    main()