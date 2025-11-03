# PowerShell script to list running services and save to a file with random name

# Get running services
$runningServices = Get-Service | Where-Object {$_.Status -eq "Running"}

# Generate a random filename
$randomFileName = "running_services_" + (Get-Random -Maximum 99999) + ".txt"

# Export the running services to the file
$runningServices | Out-File -FilePath $randomFileName

Write-Host "Running services have been saved to: $randomFileName"