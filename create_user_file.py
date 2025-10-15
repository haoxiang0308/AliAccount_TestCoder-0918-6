import json
import random
import string

# Определение структуры пользователя
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создание экземпляра структуры
user = User("Alice", 30)

# Генерация случайного имени файла
random_filename = f"user_data_{''.join(random.choices(string.ascii_letters + string.digits, k=8))}.txt"

# Запись данных пользователя в файл
with open(random_filename, 'w', encoding='utf-8') as file:
    file.write(f"Имя: {user.name}\n")
    file.write(f"Возраст: {user.age}\n")

print(f"Данные пользователя сохранены в файл: {random_filename}")