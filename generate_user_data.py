import json
import random
import string
from datetime import datetime

# Определяем структуру данных пользователя
user_data = {
    "name": "Алексей",
    "age": 30
}

# Генерируем случайное имя файла
random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
filename = f"user_data_{random_string}_{timestamp}.json"

# Сохраняем данные в файл
with open(filename, 'w', encoding='utf-8') as f:
    json.dump(user_data, f, ensure_ascii=False, indent=2)

print(f"Данные пользователя сохранены в файл: {filename}")
print(f"Содержимое файла:")
print(json.dumps(user_data, ensure_ascii=False, indent=2))