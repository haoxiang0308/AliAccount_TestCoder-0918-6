import random
import string

def generate_random_filename():
    """Генерирует случайное имя файла с расширением .py"""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}.py"

def print_hello_world():
    """Выводит 'Привет, мир!'"""
    print('Привет, мир!')

# Генерация случайного имени файла
filename = generate_random_filename()

# Сохранение функции в файл со случайным именем
with open(filename, 'w', encoding='utf-8') as file:
    file.write('def print_hello_world():\n    print(\'Привет, мир!\')\n\n# Вызов функции\nprint_hello_world()\n')

print(f'Функция сохранена в файл: {filename}')