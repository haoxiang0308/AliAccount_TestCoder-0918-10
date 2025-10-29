# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserSID = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").SID
    FullName = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").FullName
    Description = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").Description
    HomeDirectory = $env:USERPROFILE
    LogonServer = $env:LOGONSERVER
}

# Convert the user info to a string representation
$userInfoString = @"
Current User Information:
Username: $($currentUserInfo.UserName)
Domain: $($currentUserInfo.UserDomain)
Computer Name: $($currentUserInfo.ComputerName)
User SID: $($currentUserInfo.UserSID)
Full Name: $($currentUserInfo.FullName)
Description: $($currentUserInfo.Description)
Home Directory: $($currentUserInfo.HomeDirectory)
Logon Server: $($currentUserInfo.LogonServer)

Date: $(Get-Date)
"@

# Generate a random filename
$randomFileName = "UserInfo_" + (Get-Random -Maximum 99999) + ".ps1"

# Save the user information to the randomly named file
$userInfoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Current user information has been saved to: $randomFileName"
Write-Host $userInfoString