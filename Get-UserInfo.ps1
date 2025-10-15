# 获取当前用户信息的PowerShell脚本
Write-Host "当前用户信息："

# 获取当前用户名
$currentUser = $env:USERNAME
Write-Host "用户名: $currentUser"

# 获取当前域（如果适用）
$computerName = $env:COMPUTERNAME
Write-Host "计算机名: $computerName"

# 获取用户域（如果适用）
$userDomain = $env:USERDOMAIN
Write-Host "用户域: $userDomain"

# 获取用户主目录
$userProfile = $env:USERPROFILE
Write-Host "用户配置文件目录: $userProfile"

# 获取当前时间戳
$timestamp = Get-Date
Write-Host "查询时间: $timestamp"

# 获取当前用户SID（安全标识符）
try {
    $currentIdentity = [System.Security.Principal.WindowsIdentity]::GetCurrent()
    $currentUserSID = $currentIdentity.User.Value
    Write-Host "用户SID: $currentUserSID"
} catch {
    Write-Host "无法获取用户SID"
}

Write-Host "`n用户信息获取完成"