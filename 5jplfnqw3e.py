import cv2
import numpy as np
import random
import string
import os

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it if possible, and save the script to a randomly named .py file
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Try to display the image if display is available
    try:
        cv2.imshow('Loaded Image', img)
        print("Press any key on the image window to close it...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
        print(f"Image displayed successfully from {image_path}")
    except cv2.error as e:
        print(f"Could not display image due to display environment limitations: {e}")
        print(f"Image loaded successfully from {image_path} but not displayed due to headless environment")
    
    return img

def save_to_random_file():
    """
    Save this script to a randomly named .py file
    """
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Get the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write to the randomly named file
    with open(random_name, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to randomly named file: {random_name}")
    return random_name

# Example usage
if __name__ == "__main__":
    # For this example, we'll try to load an image if provided
    # Note: In a real scenario, you'd specify the actual path to your image
    import sys
    if len(sys.argv) > 1:
        image_path = sys.argv[1]
    else:
        image_path = "example.jpg"  # Default placeholder
    
    # Work with the image without trying to display it in headless environment
    if os.path.exists(image_path):
        load_and_display_image(image_path)
    else:
        print(f"Image file {image_path} does not exist. Creating a sample image to demonstrate...")
        
        # Create a sample image to demonstrate the functionality
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue color background
        
        # Draw some shapes to make it more interesting
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)
        cv2.putText(sample_img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        
        # Save the sample image to demonstrate OpenCV functionality
        sample_image_path = "sample_output.jpg"
        cv2.imwrite(sample_image_path, sample_img)
        print(f"Sample image created and saved to {sample_image_path}")
    
    # Save this script to a randomly named file
    save_to_random_file()