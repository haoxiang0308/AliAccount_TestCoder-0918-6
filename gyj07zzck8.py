import cv2
import numpy as np

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it, and save it to a new location
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return None
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press and then close the window
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    return image

# Example usage
if __name__ == "__main__":
    # For this example, we'll create and use a sample image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue color background
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(sample_image, 'Sample Image', (70, 140), cv2.FONT_HERSHEY_SIMPLEX, 0.6, (255, 255, 255), 2)
    
    # Save the sample image
    sample_image_path = "sample_image.jpg"
    cv2.imwrite(sample_image_path, sample_image)
    
    # Load and display the image
    loaded_image = load_and_display_image(sample_image_path)
    
    if loaded_image is not None:
        print("Image loaded and displayed successfully!")
