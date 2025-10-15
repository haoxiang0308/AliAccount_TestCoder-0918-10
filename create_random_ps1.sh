#!/bin/bash

# 生成随机数作为文件名的一部分
random_num=$((RANDOM % 10000))

# 创建随机命名的.ps1文件
random_filename="user-info-$random_num.ps1"

# PowerShell脚本内容
cat > "$random_filename" << 'EOF'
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
EOF

echo "PowerShell脚本已创建: $random_filename"
echo "文件内容如下："
cat "$random_filename"