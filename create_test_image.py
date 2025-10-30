from PIL import Image, ImageDraw
import random
import string

# Create a simple test image
width, height = 300, 300
image = Image.new('RGB', (width, height), color='blue')
draw = ImageDraw.Draw(image)

# Draw some shapes to make the image more interesting
draw.ellipse((50, 50, 250, 250), fill='red')
draw.rectangle((100, 100, 200, 200), fill='yellow')
draw.text((120, 140), "TEST", fill='white')

# Save the image
image.save('/workspace/test_image.jpg')
print("Test image created successfully!")