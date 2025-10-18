# PowerShell script to get a list of processes and save to a file with a random name

# Generate a random filename
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".csv"

# Get the list of processes and export to the randomly named file
Get-Process | Export-Csv -Path $randomFileName -NoTypeInformation

Write-Output "Process list saved to $randomFileName"