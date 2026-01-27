# Скрипт для получения списка процессов и сохранения в файл со случайным именем

# Получаем текущую дату и время для части имени файла
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"

# Генерируем случайное число
$randomNumber = Get-Random -Minimum 1000 -Maximum 9999

# Формируем имя файла
$fileName = "processes_$timestamp`_$randomNumber.txt"

# Путь к файлу (в текущей директории или можно указать полный путь)
$filePath = Join-Path -Path $PWD -ChildPath $fileName

# Получаем список процессов и преобразуем в строковый формат
$processes = Get-Process | Select-Object Id, ProcessName, CPU, WorkingSet | Format-Table -AutoSize | Out-String

# Сохраняем в файл
$processes | Out-File -FilePath $filePath -Encoding UTF8

Write-Host "Список процессов сохранен в файл: $filePath"
Write-Host "Размер файла: $((Get-Item $filePath).Length) байт"