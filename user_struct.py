import json
import random
import string
from datetime import datetime

# Определение класса пользователя (имитация структуры Rust)
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создание экземпляра пользователя
user = User("Алексей", 30)

print(f"Создан пользователь: Имя - {user.name}, Возраст - {user.age}")

# Генерация случайного имени файла
random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
filename = f"user_data_{timestamp}_{random_string}.json"

# Сохранение данных пользователя в файл
with open(filename, 'w', encoding='utf-8') as file:
    json.dump({"name": user.name, "age": user.age}, file, ensure_ascii=False, indent=2)

print(f"Данные пользователя сохранены в файл: {filename}")