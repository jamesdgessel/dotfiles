# SkyForge PowerShell Profile - Modular Version
# Loads feature modules for better organization

# Load all modules
. "$PSScriptRoot\modules\environment.ps1"
. "$PSScriptRoot\modules\prompt.ps1"
. "$PSScriptRoot\modules\git.ps1"
. "$PSScriptRoot\modules\skyforge.ps1"
. "$PSScriptRoot\modules\ssh.ps1"
. "$PSScriptRoot\modules\utilities.ps1"

# Personal overrides (gitignored)
$personalProfile = "$PSScriptRoot\Profile.local.ps1"
if (Test-Path $personalProfile) {
    . $personalProfile
}

Write-Host "SkyForge Ready! " -NoNewline -ForegroundColor Cyan
Write-Host "Type 'devcheck' to validate setup." -ForegroundColor Gray
