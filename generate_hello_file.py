import random
import string

def say_hello():
    print('Привет, мир!')

# Generate a random filename
random_name = 'hello_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Write the function to the file
with open(random_name, 'w', encoding='utf-8') as f:
    f.write('def say_hello():\n    print(\"Привет, мир!\")\n\n# Call the function to test it\nsay_hello()\n')

print(f'Файл создан: {random_name}')