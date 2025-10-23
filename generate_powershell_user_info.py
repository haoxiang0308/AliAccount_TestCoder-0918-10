import os
import random
import string

def generate_powershell_script():
    # PowerShell script content to get current user info
    ps_content = '''# Get current user information
Write-Host "Current User Information:"
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)

Write-Host "Username: $($currentUser.Name)"
Write-Host "User Type: $($currentUser.User)"
Write-Host "Is Administrator: $($userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"
Write-Host "Authentication Type: $($currentUser.AuthenticationType)"
Write-Host "Is Authenticated: $($currentUser.IsAuthenticated)"

# Alternative method using environment variables
Write-Host ""
Write-Host "Alternative method using environment variables:"
Write-Host "Username: $env:USERNAME"
Write-Host "User Domain: $env:USERDOMAIN"
Write-Host "Computer Name: $env:COMPUTERNAME"
Write-Host "User Profile Path: $env:USERPROFILE"
'''
    
    # Generate a random filename for the PowerShell script
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    ps_filename = f"{random_name}.ps1"
    
    # Write the PowerShell content to the file
    with open(ps_filename, 'w', encoding='utf-8') as f:
        f.write(ps_content)
    
    print(f"PowerShell script created: {ps_filename}")
    return ps_filename

if __name__ == "__main__":
    generate_powershell_script()