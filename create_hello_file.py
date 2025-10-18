import random
import string
import os

def generate_random_filename():
    name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f'{name}.py'

def hello_world():
    print('Привет, мир!')

# Generate a unique filename
filename = generate_random_filename()
while os.path.exists(filename):
    filename = generate_random_filename()

# Write the function to the file
with open(filename, 'w', encoding='utf-8') as f:
    f.write('def hello_world():\n    print(\'Привет, мир!\')\n\nhello_world()\n')

print(f'Файл создан: {filename}')