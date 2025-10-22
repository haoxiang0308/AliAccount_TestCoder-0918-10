# Получаем список процессов и сохраняем в файл со случайным именем
$processes = Get-Process
$randomFileName = "processes_" + (Get-Random -Maximum 99999) + ".txt"
$processes | Out-File -FilePath $randomFileName
Write-Host "Список процессов сохранен в файл: $randomFileName"