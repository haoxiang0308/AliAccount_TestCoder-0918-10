#!/bin/bash

# Script to generate a PowerShell script with current user info and save it with a random name

# Generate a random filename
random_name="user_info_$(date +%s%N | sha256sum | head -c 8).ps1"

# Create the PowerShell script content with user information
cat > "$random_name" << 'EOF'
# Current User Information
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
EOF

echo "Created user info script with random name: $random_name"
echo "File location: $(pwd)/$random_name"