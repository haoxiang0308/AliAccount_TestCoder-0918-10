# PowerShell script to get current user information
# Get basic user information
$userName = $env:USERNAME
$computerName = $env:COMPUTERNAME
$userDomain = $env:USERDOMAIN
$currentDirectory = Get-Location

# Create user info object
$userInfo = @{
    UserName = $userName
    ComputerName = $computerName
    UserDomain = $userDomain
    CurrentDirectory = $currentDirectory
    Date = Get-Date
}

# Display user information
Write-Host "Current User Information:"
Write-Host "Username: $($userInfo.UserName)"
Write-Host "Computer Name: $($userInfo.ComputerName)"
Write-Host "User Domain: $($userInfo.UserDomain)"
Write-Host "Current Directory: $($userInfo.CurrentDirectory)"
Write-Host "Date: $($userInfo.Date)"

# Save to file with random name
$randomFileName = "UserInfo_$(Get-Random -Maximum 10000).ps1"
$userInfo | Export-Clixml -Path $randomFileName
Write-Host "User information saved to: $randomFileName"