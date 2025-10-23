# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserSID = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").SID
    FullName = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").FullName
    HomeDirectory = $env:USERPROFILE
    LogonServer = $env:LOGONSERVER
}

# 显示当前用户信息
Write-Host "当前用户信息：" -ForegroundColor Green
$currentUserInfo | Format-List

# 生成随机文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 1000000).ToString() + ".ps1"

# 创建包含用户信息的新脚本内容
$newScriptContent = @"
# 随机生成的用户信息文件
`$userInfo = @{
    UserName = "$($currentUserInfo.UserName)"
    UserDomain = "$($currentUserInfo.UserDomain)"
    ComputerName = "$($currentUserInfo.ComputerName)"
    UserSID = "$($currentUserInfo.UserSID)"
    FullName = "$($currentUserInfo.FullName)"
    HomeDirectory = "$($currentUserInfo.HomeDirectory)"
    LogonServer = "$($currentUserInfo.LogonServer)"
}

Write-Host "用户信息：" -ForegroundColor Green
`$userInfo | Format-List
"@

# 将内容写入随机命名的文件
$newScriptContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "用户信息已保存到文件: $randomFileName" -ForegroundColor Yellow