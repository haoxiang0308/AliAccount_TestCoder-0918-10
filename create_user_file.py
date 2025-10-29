import json
import random
import string
from datetime import datetime

# Определяем класс, который будет представлять структуру User
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр пользователя
user = User("John Doe", 25)

# Генерируем случайное имя файла
random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
filename = f"user_{timestamp}_{random_string}.json"

# Сохраняем данные пользователя в файл
with open(filename, 'w', encoding='utf-8') as file:
    json.dump({"name": user.name, "age": user.age}, file, ensure_ascii=False, indent=2)

print(f"User data saved to file: {filename}")