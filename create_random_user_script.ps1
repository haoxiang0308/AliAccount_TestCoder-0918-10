# PowerShell script that creates another PowerShell script with current user info and saves it with a random name

# Function to get current user information
function Get-CurrentUserInfo {
    $userInfo = @"
# Current User Information
`$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
`$userPrincipal = New-Object System.Security.Principal.WindowsPrincipal(`$currentUser)

Write-Host "Current User Information:"
Write-Host "Username: `$(`$currentUser.Name)"
Write-Host "User Type: `$(`$userPrincipal.Identity.AuthenticationType)"
Write-Host "Is Admin: `$(`$userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"

# Alternative method using environment variables
Write-Host ""
Write-Host "Alternative Method:"
Write-Host "Username: `$env:USERNAME"
Write-Host "User Domain: `$env:USERDOMAIN"
Write-Host "User Profile: `$env:USERPROFILE"
Write-Host "Computer Name: `$env:COMPUTERNAME"

# Get more detailed user information
`$userDetails = Get-WmiObject -Class Win32_UserAccount | Where-Object {`$_.Name -eq `$env:USERNAME}
if (`$userDetails) {
    Write-Host ""
    Write-Host "Detailed User Information:"
    Write-Host "Full Name: `$(`$userDetails.FullName)"
    Write-Host "Description: `$(`$userDetails.Description)"
    Write-Host "SID: `$(`$userDetails.SID)"
}
"@
    return $userInfo
}

# Generate a random filename
$randomName = "user_info_" + (Get-Random -Maximum 99999) + ".ps1"

# Get the user info script content
$userInfoScript = Get-CurrentUserInfo

# Save the script to the random-named file
$userInfoScript | Out-File -FilePath $randomName -Encoding UTF8

Write-Host "Created user info script with random name: $randomName"
Write-Host "File location: $(Get-Location)\$randomName"