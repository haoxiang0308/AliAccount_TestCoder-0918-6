# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    UserDNSDomain = $env:USERDNSDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserProfile = $env:USERPROFILE
    LogonServer = $env:LOGONSERVER
    UserSID = (Get-WmiObject Win32_UserAccount | Where-Object {$_.Name -eq $env:USERNAME}).SID
}

# Convert user info to a formatted string
$userInfoString = @"
# Current User Information
UserName: $($currentUserInfo.UserName)
UserDomain: $($currentUserInfo.UserDomain)
UserDNSDomain: $($currentUserInfo.UserDNSDomain)
ComputerName: $($currentUserInfo.ComputerName)
UserProfile: $($currentUserInfo.UserProfile)
LogonServer: $($currentUserInfo.LogonServer)
UserSID: $($currentUserInfo.UserSID)

# Additional user details from .NET
"@ + "
Add-Type -AssemblyName System.DirectoryServices.AccountManagement
\$context = New-Object System.DirectoryServices.AccountManagement.PrincipalContext([System.DirectoryServices.AccountManagement.ContextType]::Machine)
\$userPrincipal = [System.DirectoryServices.AccountManagement.UserPrincipal]::FindByIdentity(\$context, \$env:USERNAME)
\$groups = \$userPrincipal.GetGroups() | ForEach-Object {`$_.Name}

Write-Host 'Groups: ' -ForegroundColor Green
\$groups | ForEach-Object { Write-Host `- $_ }
"

# Generate a random filename with .ps1 extension
$randomFileName = "UserInfo_" + (Get-Random -Maximum 99999) + ".ps1"

# Save the user information to the randomly named file
$userInfoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Current user information has been saved to: $randomFileName" -ForegroundColor Green
Write-Host "File location: $(Get-Location)\$randomFileName" -ForegroundColor Yellow

# Display the user information in the console as well
Write-Host "`nCurrent User Information:" -ForegroundColor Cyan
Write-Host $userInfoString