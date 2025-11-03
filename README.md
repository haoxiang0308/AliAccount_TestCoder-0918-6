# PowerShell Service Listing Script

The file `list_running_services.ps1` contains a PowerShell script that:

1. Lists all running services using the `Get-Service` cmdlet with a filter for status "Running"
2. Generates a random filename in the format "running_services_[random_number].txt"
3. Saves the list of running services to that file
4. Displays a message indicating where the file was saved

## Note about execution environment

This script is written for PowerShell and will not run directly in this Linux environment. To execute it, you would need:

- Windows with PowerShell installed, or
- PowerShell Core installed on Linux (which is not present in this environment)

## Alternative for Linux

If you want to list running services in Linux, you could use commands like:

```bash
systemctl list-units --type=service --state=running
```

Or to save to a file with a random name:

```bash
systemctl list-units --type=service --state=running > "running_services_$$$(date +%s).txt"
```