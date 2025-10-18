#!/bin/bash

# 生成PowerShell脚本以获取当前用户信息并保存到随机命名的.ps1文件中

# PowerShell脚本内容
PS_SCRIPT_CONTENT='
# 获取当前用户信息
Write-Host "Current User Information:" -ForegroundColor Green
$userInfo = Get-WMIObject -Class Win32_ComputerSystem | Select-Object Username
Write-Host "Current User: $($userInfo.Username)"

# 获取更详细的用户信息
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
Write-Host "User Name: $($currentUser.Name)"
Write-Host "Authenticated: $($currentUser.IsAuthenticated)"
Write-Host "Authentication Type: $($currentUser.AuthenticationType)"

# 获取当前用户环境变量
Write-Host "User Environment Variables:" -ForegroundColor Green
Get-ChildItem Env: | Where-Object {$_.Name -like "*USER*"}

# 获取当前进程信息
Write-Host "Process Information:" -ForegroundColor Green
Get-Process -Id $PID | Select-Object ProcessName, Id, UserName
'

# 生成随机文件名
RANDOM_FILENAME=$(mktemp --suffix=.ps1)

# 将PowerShell脚本内容写入文件
echo "$PS_SCRIPT_CONTENT" > "$RANDOM_FILENAME"

echo "PowerShell script created: $RANDOM_FILENAME"
echo "Script content:"
echo "$PS_SCRIPT_CONTENT"