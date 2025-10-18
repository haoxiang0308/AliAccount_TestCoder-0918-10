#!/bin/bash

# Проверяем, передан ли аргумент
if [ $# -eq 0 ]; then
    echo "Использование: $0 <имя_файла>"
    exit 1
fi

# Имя исходного файла
source_file="$1"

# Проверяем, существует ли файл
if [ ! -f "$source_file" ]; then
    echo "Файл $source_file не существует"
    exit 1
fi

# Генерируем случайное имя для резервной копии
backup_name="/workspace/backup_$(date +%s%N)_$$.tar.gz"

# Создаем резервную копию
cp "$source_file" "$backup_name"

echo "Резервная копия файла $source_file создана как $backup_name"