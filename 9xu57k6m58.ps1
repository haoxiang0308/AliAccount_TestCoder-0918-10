# Get current user information
$currentUser = $env:USERNAME
$userDomain = $env:USERDOMAIN
$userSID = (Get-WmiObject -Class Win32_ComputerSystem).UserName
$fullName = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$currentUser'").FullName
$description = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$currentUser'").Description

# Display user information
Write-Host "User Information:"
Write-Host "Username: $currentUser"
Write-Host "Domain: $userDomain"
Write-Host "Full Name: $fullName"
Write-Host "Description: $description"

# Alternative method using .NET
$userInfo = [System.Security.Principal.WindowsIdentity]::GetCurrent()
Write-Host "User SID: $($userInfo.User.Value)"
Write-Host "Authenticated: $($userInfo.IsAuthenticated)"
Write-Host "Authentication Type: $($userInfo.AuthenticationType)"
