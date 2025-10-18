#!/usr/bin/env python3
"""
Демонстрация структуры данных, аналогичной Rust-структуре с полями имя и возраст,
с сохранением в файл со случайным именем.
"""

import pickle
import random
import string
from datetime import datetime
from dataclasses import dataclass

@dataclass
class User:
    """Аналог Rust-структуры User с полями имя и возраст"""
    name: str
    age: int

def generate_random_filename(prefix="user_data", extension="pkl"):
    """Генерирует случайное имя файла с префиксом и расширением"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"{prefix}_{timestamp}_{random_string}.{extension}"

def main():
    # Создание экземпляра структуры (класса) User
    user = User(name="Алексей", age=30)
    
    print(f"Создан пользователь: {user}")
    
    # Генерация случайного имени файла
    filename = generate_random_filename()
    
    # Сохранение данных пользователя в файл
    with open(filename, 'wb') as file:
        pickle.dump(user, file)
    
    print(f"Данные пользователя сохранены в файл: {filename}")
    
    # Проверка: чтение из файла
    with open(filename, 'rb') as file:
        loaded_user = pickle.load(file)
    
    print(f"Загруженный пользователь из файла: {loaded_user}")

if __name__ == "__main__":
    main()