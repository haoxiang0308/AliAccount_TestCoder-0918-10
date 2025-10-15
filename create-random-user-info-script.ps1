# 生成随机文件名
$randomFileName = "user-info-" + (Get-Random -Maximum 10000) + ".ps1"

# 定义要写入的PowerShell脚本内容
$scriptContent = @'
# 获取当前用户信息
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    HomePath = $env:HOMEPATH
    UserProfile = $env:USERPROFILE
    OSVersion = [System.Environment]::OSVersion.VersionString
    CurrentDirectory = Get-Location
    DateTime = Get-Date
}

# 显示用户信息
Write-Host "Current User Information:" -ForegroundColor Green
Write-Host "===========================" -ForegroundColor Green
foreach ($key in $currentUserInfo.Keys) {
    Write-Host "$key : $($currentUserInfo[$key])"
}

# 将信息保存到变量中，以便后续使用
$userInfo = $currentUserInfo
'@

# 将脚本内容写入随机命名的文件
$scriptContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "PowerShell脚本已创建: $randomFileName" -ForegroundColor Yellow
Write-Host "脚本内容:" -ForegroundColor Cyan
Get-Content $randomFileName