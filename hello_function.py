import random
import string

def generate_random_filename():
    """Генерирует случайное имя файла с расширением .py"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def hello_world():
    """Функция, которая выводит 'Привет, мир!'"""
    print('Привет, мир!')

if __name__ == "__main__":
    # Генерируем случайное имя файла
    random_filename = generate_random_filename()
    
    # Создаем содержимое файла с функцией
    content = '''def hello_world():
    print('Привет, мир!')

if __name__ == "__main__":
    hello_world()
'''
    
    # Сохраняем функцию в файл со случайным именем
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(content)
    
    print(f"Функция сохранена в файл: {random_filename}")