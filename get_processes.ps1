# PowerShell script to get list of processes and save to a file with random name
$processes = Get-Process
$randomName = "processes_" + (Get-Random -Maximum 10000) + ".csv"
$processes | Export-Csv -Path $randomName -NoTypeInformation
Write-Output "Process list saved to $randomName"