# Скрипт PowerShell для получения списка процессов и сохранения в файл со случайным именем

# Генерация случайного имени файла
$randomName = [System.IO.Path]::GetRandomFileName()
$fileName = "$randomName.txt"

# Получение списка процессов и сохранение в файл
Get-Process | Out-File -FilePath $fileName

Write-Host "Список процессов сохранен в файл: $fileName"