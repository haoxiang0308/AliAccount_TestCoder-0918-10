# PowerShell Script for Process Listing

This repository contains a PowerShell script that retrieves a list of running processes and saves it to a file with a random name.

## Script Details

The `get_processes.ps1` script:
- Generates a random filename using `[System.IO.Path]::GetRandomFileName()`
- Gets the list of all running processes using `Get-Process`
- Saves the process list to a text file
- Outputs the name of the created file

## Usage

Run the script in PowerShell:
```powershell
.\get_processes.ps1
```

The script will create a text file with a random name in the current directory containing the list of processes.