# PowerShell script to get current user information
# Get current user details
$userInfo = Get-LocalUser -Name $env:USERNAME
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
$currentTime = Get-Date

# Display user information
Write-Host "Current User Information:"
Write-Host "Username: $($userInfo.Name)"
Write-Host "Full Name: $($userInfo.FullName)"
Write-Host "Enabled: $($userInfo.Enabled)"
Write-Host "Password Last Set: $($userInfo.PasswordLastSet)"
Write-Host "Last Logon: $($userInfo.LastLogon)"
Write-Host "Current User (Alternative Method): $currentUser"
Write-Host "Current Time: $currentTime"