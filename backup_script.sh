#!/bin/bash

# Проверяем, передан ли аргумент
if [ $# -ne 1 ]; then
    echo "Использование: $0 <имя_файла_для_резервного_копирования>"
    exit 1
fi

source_file=$1

# Проверяем, существует ли файл
if [ ! -f "$source_file" ]; then
    echo "Ошибка: файл $source_file не существует"
    exit 1
fi

# Генерируем случайное имя для резервной копии
random_name=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 16 | head -n 1)
backup_file="${random_name}.bak"

# Создаем резервную копию
cp "$source_file" "$backup_file"

echo "Резервная копия файла $source_file создана как $backup_file"