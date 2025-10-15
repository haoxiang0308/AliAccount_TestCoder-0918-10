#!/bin/bash

# Проверяем, передан ли аргумент
if [ $# -eq 0 ]; then
    echo "Ошибка: не указан файл для резервного копирования."
    echo "Использование: $0 <путь_к_файлу>"
    exit 1
fi

INPUT_FILE="$1"

# Проверяем, существует ли файл
if [ ! -f "$INPUT_FILE" ]; then
    echo "Ошибка: файл $INPUT_FILE не существует."
    exit 1
fi

# Генерируем уникальное имя файла
BACKUP_NAME="backup_$(date +%s%N).bak"
BACKUP_PATH="/tmp/$BACKUP_NAME"

# Копируем файл
cp "$INPUT_FILE" "$BACKUP_PATH"

echo "Резервная копия файла '$INPUT_FILE' создана: $BACKUP_PATH"