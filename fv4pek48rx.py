import cv2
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
