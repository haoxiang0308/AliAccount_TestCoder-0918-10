# PowerShell script to list running services and save to a file with random name
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".txt"
Get-Service | Where-Object {$_.Status -eq "Running"} | Out-File -FilePath $randomFileName
Write-Host "Running services saved to: $randomFileName"