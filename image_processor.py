import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(ext="py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.{ext}"

def main():
    # Load an image from file
    image_path = "sample_image.jpg"  # Using the sample image we created
    
    if not os.path.exists(image_path):
        print(f"Image file {image_path} does not exist!")
        # Create a sample image if it doesn't exist
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)
        cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(image_path, image)
        print("Created sample image as it did not exist.")
    
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press (0 means wait indefinitely)
    print("Press any key to close the image window and continue...")
    cv2.waitKey(0)
    
    # Close all OpenCV windows
    cv2.destroyAllWindows()
    
    # Generate a random filename for a Python file
    random_py_filename = generate_random_filename("py")
    
    # The content to save to the randomly named .py file
    script_content = '''import cv2
import numpy as np

# This is a randomly generated Python script that processes an image

def process_image():
    # Load an image
    image = cv2.imread("sample_image.jpg")
    
    if image is not None:
        print(f"Processing image with shape: {image.shape}")
        
        # Display the image
        cv2.imshow('Processed Image', image)
        cv2.waitKey(0)
        cv2.destroyAllWindows()
        
        # Save with a new name
        import random
        import string
        random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
        cv2.imwrite(f"processed_{random_name}.jpg", image)
        print("Image processed and saved!")

if __name__ == "__main__":
    process_image()
'''
    
    # Write the script content to the randomly named .py file
    with open(random_py_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved successfully as: {random_py_filename}")

if __name__ == "__main__":
    main()