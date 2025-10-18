# PowerShell script to get current user information
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)

Write-Host "Current User Information:"
Write-Host "Username: $($currentUser.Name)"
Write-Host "User Type: $($userPrincipal.Identity.AuthenticationType)"
Write-Host "Is Admin: $($userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"

# Alternative method using environment variables
Write-Host ""
Write-Host "Alternative Method:"
Write-Host "Username: $env:USERNAME"
Write-Host "User Domain: $env:USERDOMAIN"
Write-Host "User Profile: $env:USERPROFILE"
Write-Host "Computer Name: $env:COMPUTERNAME"

# Get more detailed user information
$userDetails = Get-WmiObject -Class Win32_UserAccount | Where-Object {$_.Name -eq $env:USERNAME}
if ($userDetails) {
    Write-Host ""
    Write-Host "Detailed User Information:"
    Write-Host "Full Name: $($userDetails.FullName)"
    Write-Host "Description: $($userDetails.Description)"
    Write-Host "SID: $($userDetails.SID)"
}