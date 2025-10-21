# 获取当前用户信息的PowerShell脚本

# 获取当前用户的基本信息
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserPrincipalName = $null
    FullName = $null
    SID = $null
}

# 尝试获取更多用户信息
try {
    $currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
    $currentUserInfo.SID = $currentUser.User.Value
    
    # 获取用户全名（如果可用）
    $currentUserPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)
    $identity = $currentUserPrincipal.Identity
    $currentUserInfo.UserPrincipalName = $identity.Name
} 
catch {
    Write-Host "无法获取额外的用户信息: $($_.Exception.Message)"
}

# 显示用户信息
Write-Host "当前用户信息:"
Write-Host "=============="
foreach ($key in $currentUserInfo.Keys) {
    Write-Host "$key : $($currentUserInfo[$key])"
}

# 返回用户信息对象
return $currentUserInfo