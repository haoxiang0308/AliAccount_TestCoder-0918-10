# PowerShell script to get current user information
# Get current user details
try {
    $userInfo = Get-LocalUser -Name $env:USERNAME -ErrorAction SilentlyContinue
    if ($userInfo) {
        Write-Host "Local User Information:"
        Write-Host "Name: $($userInfo.Name)"
        Write-Host "Full Name: $($userInfo.FullName)"
        Write-Host "Enabled: $($userInfo.Enabled)"
        Write-Host "Password Last Set: $($userInfo.PasswordLastSet)"
        Write-Host "Last Logon: $($userInfo.LastLogon)"
        Write-Host ""
    }
} catch {
    Write-Host "Could not retrieve local user information: $_"
}

# Get current Windows identity
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
$currentPrincipal = [System.Security.Principal.WindowsPrincipal] [System.Security.Principal.WindowsIdentity]::GetCurrent()

Write-Host "Current User (Windows Identity): $currentUser"
Write-Host "Is Administrator: $currentPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)"
Write-Host "Current Time: $(Get-Date)"

# Get additional system information
Write-Host ""
Write-Host "Additional System Information:"
Write-Host "Computer Name: $env:COMPUTERNAME"
Write-Host "User Domain: $env:USERDOMAIN"
Write-Host "User Profile Path: $env:USERPROFILE"
