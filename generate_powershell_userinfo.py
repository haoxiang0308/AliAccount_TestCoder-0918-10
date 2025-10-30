#!/usr/bin/env python3
import os
import random
import string

def generate_random_filename():
    """Generate a random .ps1 filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.ps1"

def create_powershell_script():
    """Create PowerShell script to get current user info"""
    ps_script_content = '''# Get current user information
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
'''
    
    # Generate random filename
    filename = generate_random_filename()
    filepath = os.path.join('/workspace', filename)
    
    # Write the PowerShell script to file
    with open(filepath, 'w') as f:
        f.write(ps_script_content)
    
    print(f"PowerShell script saved to: {filepath}")
    return filepath

if __name__ == "__main__":
    create_powershell_script()