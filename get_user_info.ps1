# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$userInfo = Get-LocalUser -Name $env:USERNAME
$userDetails = @{
    Name = $userInfo.Name
    Enabled = $userInfo.Enabled
    LastLogon = $userInfo.LastLogon
    Description = $userInfo.Description
    SID = $userInfo.SID
}

# Convert user details to PowerShell hashtable string
$userDetailsString = "@{`n"
foreach ($key in $userDetails.Keys) {
    if ($userDetails[$key] -is [DateTime]) {
        $userDetailsString += "    $key = '$($userDetails[$key])'`n"
    } else {
        $userDetailsString += "    $key = '$($userDetails[$key])'`n"
    }
}
$userDetailsString += "}"

# Generate random filename
$randomFileName = "user_info_" + (Get-Random -Maximum 1000000) + ".ps1"

# Save the user information to the randomly named file
$userDetailsString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Current user information:"
Write-Host $userDetailsString
Write-Host ""
Write-Host "Saved to file: $randomFileName"