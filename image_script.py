import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_and_display_image(image_path=None):
    """
    Load an image using OpenCV, display it, and save this script with a random name.
    If no image is provided, create a simple test image.
    """
    # If no image path provided, create a simple test image
    if image_path is None:
        # Create a simple test image
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 0]  # Blue background
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)  # Green rectangle
        cv2.putText(img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        print("Created a test image since no image path was provided.")
    else:
        # Load the image from the provided path
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}. Creating a test image instead.")
            img = np.zeros((300, 300, 3), dtype=np.uint8)
            img[:] = [255, 100, 0]  # Blue background
            cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)  # Green rectangle
            cv2.putText(img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Check if we're in a headless environment
    try:
        cv2.imshow('Image', img)
        print("Displaying image. Press any key to close the window and continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error:
        print("Could not display image (possibly running in headless environment). Saving image instead...")
        # Save the image to a file if display fails
        import time
        timestamp = str(int(time.time()))
        image_filename = f"displayed_image_{timestamp}.jpg"
        cv2.imwrite(image_filename, img)
        print(f"Image saved as {image_filename}")
    
    # Get the current script content
    script_content = '''import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_and_display_image(image_path=None):
    """
    Load an image using OpenCV, display it, and save this script with a random name.
    If no image is provided, create a simple test image.
    """
    # If no image path provided, create a simple test image
    if image_path is None:
        # Create a simple test image
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 0]  # Blue background
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)  # Green rectangle
        cv2.putText(img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        print("Created a test image since no image path was provided.")
    else:
        # Load the image from the provided path
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}. Creating a test image instead.")
            img = np.zeros((300, 300, 3), dtype=np.uint8)
            img[:] = [255, 100, 0]  # Blue background
            cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)  # Green rectangle
            cv2.putText(img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Check if we're in a headless environment
    try:
        cv2.imshow('Image', img)
        print("Displaying image. Press any key to close the window and continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error:
        print("Could not display image (possibly running in headless environment). Saving image instead...")
        # Save the image to a file if display fails
        import time
        timestamp = str(int(time.time()))
        image_filename = f"displayed_image_{timestamp}.jpg"
        cv2.imwrite(image_filename, img)
        print(f"Image saved as {image_filename}")
    
    # Generate a random filename and save this script
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content)
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    # Example usage - you can pass an image path as argument
    # load_and_display_image("path/to/your/image.jpg")
    load_and_display_image()  # This will create and display a test image
'''

    # Generate a random filename and save this script
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content)
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    # Example usage - you can pass an image path as argument
    # load_and_display_image("path/to/your/image.jpg")
    load_and_display_image()  # This will create and display a test image