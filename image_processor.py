import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a sample image if no image is available
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 100]  # Blue background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    # Save the sample image
    sample_img_path = "sample_image.jpg"
    cv2.imwrite(sample_img_path, sample_image)
    
    # Load the image using OpenCV
    image = cv2.imread(sample_img_path)
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Check if DISPLAY environment variable exists (for Unix-like systems)
    import os
    if os.environ.get('DISPLAY'):
        # Try to create a window to see if display is available
        try:
            cv2.imshow('Loaded Image', image)
            print("Displaying image. Press any key in the image window to continue...")
            cv2.waitKey(0)  # Wait for a key press
            cv2.destroyAllWindows()  # Close the image window
        except:
            print("Could not display image in GUI environment, skipping display...")
    else:
        print("Running in headless environment, skipping display...")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the content for the random .py file
    script_content = f'''# Randomly generated Python script
import cv2
import numpy as np

# This script was randomly generated

def process_image():
    # Load and process image
    img = cv2.imread('{sample_img_path}')
    if img is not None:
        print("Processing image of shape:", img.shape)
        # Example processing: convert to grayscale
        gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
        print("Converted to grayscale")
    else:
        print("Could not load image")

if __name__ == "__main__":
    process_image()
'''
    
    # Save the script with the random name
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Created new Python file: {random_filename}")
    print("Script completed successfully!")

if __name__ == "__main__":
    main()