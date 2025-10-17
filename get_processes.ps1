# PowerShell script to get list of processes and save to a file with random name

# Generate a random filename
$randomName = "processes_" + (Get-Random -Maximum 99999) + ".csv"

# Get the list of processes and export to CSV file
Get-Process | Export-Csv -Path $randomName -NoTypeInformation

Write-Output "Process list saved to $randomName"