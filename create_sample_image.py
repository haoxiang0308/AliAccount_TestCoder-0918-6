from PIL import Image, ImageDraw
import random
import string

# Generate a random filename
def random_filename(ext=".jpg"):
    letters = string.ascii_lowercase + string.digits
    return ''.join(random.choice(letters) for i in range(10)) + ext

# Create a sample image with some shapes and colors
img = Image.new('RGB', (400, 300), color=(73, 109, 137))
d = ImageDraw.Draw(img)

# Draw some shapes
d.rectangle([10, 10, 100, 100], fill=(random.randint(0, 255), random.randint(0, 255), random.randint(0, 255)))
d.ellipse([150, 50, 250, 150], fill=(random.randint(0, 255), random.randint(0, 255), random.randint(0, 255)))
d.polygon([(200, 200), (250, 200), (225, 150)], fill=(random.randint(0, 255), random.randint(0, 255), random.randint(0, 255)))

# Save the image
img.save('/workspace/sample_image.jpg')
print("Sample image created successfully!")