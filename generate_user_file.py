import json
import random
import string
import time

# Определяем структуру пользователя
user_data = {
    "name": "Алексей",
    "age": 30
}

# Генерируем случайное имя файла
timestamp = int(time.time() * 1000000)  # микросекунды для уникальности
random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
filename = f"user_data_{timestamp}_{random_suffix}.json"

# Сохраняем данные в файл
with open(filename, 'w', encoding='utf-8') as file:
    json.dump(user_data, file, ensure_ascii=False, indent=4)

print(f"Структура пользователя сохранена в файл: {filename}")