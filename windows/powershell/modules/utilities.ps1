# General Utilities

# Enhanced ls
function ll { Get-ChildItem @args | Format-Table -AutoSize }
function la { Get-ChildItem -Force @args | Format-Table -AutoSize }

# Profile management
function Edit-Profile {
    code $PROFILE
}
Set-Alias ep Edit-Profile

function Reload-Profile {
    . $PROFILE
    Write-Host "Profile reloaded!" -ForegroundColor Green
}
Set-Alias reload Reload-Profile

# Find files
function ff {
    param([string]$pattern)
    Get-ChildItem -Recurse -Filter $pattern
}

# Grep (use ripgrep if available)
function grep {
    param(
        [string]$pattern,
        [string]$path = "."
    )
    
    if (Get-Command rg -ErrorAction SilentlyContinue) {
        rg $pattern $path
    } else {
        Select-String -Pattern $pattern -Path "$path\*" -Recurse
    }
}

# Quick notes
function note {
    param([string]$text)
    $notePath = "$env:USERPROFILE\notes.txt"
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    "$timestamp - $text" | Add-Content $notePath
    Write-Host "Note saved to $notePath" -ForegroundColor Green
}

# System info
function sysinfo {
    Get-ComputerInfo | Select-Object CsName, WindowsVersion, OsArchitecture, CsTotalPhysicalMemory
}

# AWS helpers
function aws-profiles {
    if (Test-Path "$env:USERPROFILE\.aws\credentials") {
        Get-Content "$env:USERPROFILE\.aws\credentials" | Select-String '^\[.*\]$'
    }
}

function aws-profile {
    param([string]$profile)
    $env:AWS_PROFILE = $profile
    Write-Host "AWS Profile set to: $profile" -ForegroundColor Green
}

# Quick cd up multiple levels
function .. { Set-Location .. }
function ... { Set-Location ..\.. }
function .... { Set-Location ..\..\.. }
