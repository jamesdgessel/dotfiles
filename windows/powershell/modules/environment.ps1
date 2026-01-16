# Environment Setup
$env:DEV_HOME = 'C:\Users\SkyForge\code-env'
$env:SKYFORGE_ROOT = "$env:DEV_HOME\Code\skyforge"

# Load SkyForge config
$configPath = "$env:DEV_HOME\scripts\config.json"
if (Test-Path $configPath) {
    $global:SkyConfig = Get-Content $configPath | ConvertFrom-Json
}

# Add scripts to PATH
$scriptsPath = "$PSScriptRoot\..\scripts"
$scriptsFullPath = Resolve-Path $scriptsPath -ErrorAction SilentlyContinue
if ($scriptsFullPath -and $env:PATH -notlike "*$scriptsFullPath*") {
    $env:PATH = "$env:PATH;$scriptsFullPath"
}
