#!/bin/bash

# Проверяем, передан ли файл для резервного копирования
if [ $# -ne 1 ]; then
    echo "Использование: $0 <файл_для_резервного_копирования>"
    exit 1
fi

original_file="$1"

# Проверяем, существует ли файл
if [ ! -f "$original_file" ]; then
    echo "Файл $original_file не существует"
    exit 1
fi

# Генерируем случайное имя файла для резервной копии
backup_name="/workspace/backup_$(date +%s%N)_$$.tar.gz"

# Создаем резервную копию
tar -czf "$backup_name" -C "$(dirname "$original_file")" "$(basename "$original_file")"

echo "Резервная копия создана: $backup_name"