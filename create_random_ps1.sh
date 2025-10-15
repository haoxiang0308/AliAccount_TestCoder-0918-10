#!/bin/bash

# 生成随机文件名的PowerShell脚本
random_name="user_info_$(openssl rand -hex 6).ps1"

# 复制脚本内容到随机命名的文件
cat > "/workspace/$random_name" << 'EOF'
# PowerShell脚本：获取当前用户信息
Write-Host "获取当前用户信息..."

# 获取当前用户信息
$currentUserInfo = [System.Security.Principal.WindowsIdentity]::GetCurrent()

Write-Host "用户名: $($currentUserInfo.Name)"
Write-Host "用户类型: $($currentUserInfo.UserType)"
Write-Host "认证类型: $($currentUserInfo.AuthenticationType)"

# 获取当前用户名（简单方式）
$currentUser = $env:USERNAME
Write-Host "当前登录用户名: $currentUser"

# 获取用户域
$userDomain = $env:USERDOMAIN
Write-Host "用户域: $userDomain"

# 获取用户全名（如果可用）
$userFullName = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$currentUser'").FullName
Write-Host "用户全名: $userFullName"

# 获取用户主目录
$userHomeDir = $env:USERPROFILE
Write-Host "用户主目录: $userHomeDir"

# 获取SID
$userSID = $currentUserInfo.User.Value
Write-Host "用户SID: $userSID"
EOF

echo "PowerShell脚本已保存到: /workspace/$random_name"