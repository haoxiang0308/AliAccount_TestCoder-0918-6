import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def process_image():
    # Create a sample image if no image exists
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue tinted image
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(sample_image, 'Sample Image', (70, 160), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    # Save the sample image
    sample_path = 'sample_image.jpg'
    cv2.imwrite(sample_path, sample_image)
    
    # Load the image
    image = cv2.imread(sample_path)
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    # Check if we're in a GUI environment before displaying
    try:
        cv2.imshow('Loaded Image', image)
        print("Displaying image. Press any key to close the window and continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error as e:
        print(f"Could not display image in this environment: {e}")
        print("Continuing without displaying image...")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the image processing script with a random name
    script_content = '''import cv2
import numpy as np

# Load an image
image_path = "sample_image.jpg"
image = cv2.imread(image_path)

if image is not None:
    # Display the image
    cv2.imshow("Image", image)
    print("Displaying image. Press any key to close the window.")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Optionally save the image again with a different name
    output_path = "output_image.jpg"
    cv2.imwrite(output_path, image)
    print(f"Image saved as {output_path}")
else:
    print("Could not load the image")
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as {random_filename}")
    
    # Clean up the sample image file
    if os.path.exists(sample_path):
        os.remove(sample_path)

if __name__ == "__main__":
    process_image()