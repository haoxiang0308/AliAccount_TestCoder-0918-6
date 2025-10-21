# PowerShell script to get list of processes and save to a file with random name
# Note: This script is designed to run on Windows with PowerShell available
# In a Linux environment, PowerShell commands will not work

$processes = Get-Process
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".txt"
$processes | Out-File -FilePath $randomFileName
Write-Host "Process list saved to $randomFileName"