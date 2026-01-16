# SkyForge PowerShell Profile - Updated with Zoxide
# PowerShell 7+ (cross-platform)

`$env:DEV_HOME = 'C:\Users\SkyForge\code-env'
`$env:SKYFORGE_ROOT = "`$env:DEV_HOME\Code\skyforge"

`$configPath = "`$env:DEV_HOME\scripts\config.json"
if (Test-Path `$configPath) {
    `$global:SkyConfig = Get-Content `$configPath | ConvertFrom-Json
}

# Starship prompt
Invoke-Expression (&starship init powershell)

# Zoxide (smart cd)
Invoke-Expression (& { (zoxide init powershell | Out-String) })

# Git aliases
function g { git @args }
function gs { git status -sb }
function ga { git add @args }
function gaa { git add -A }
function gc { git commit -m @args }
function gco { git checkout @args }
function gb { git branch @args }
function gp { git push @args }
function gpl { git pull @args }
function gll { git log --oneline --graph --decorate --all }
function gd { git diff @args }

function gacp {
    param([string]`$message)
    git add -A; git commit -m `$message; git push
}

# SkyForge shortcuts
function devcheck { & "`$env:DEV_HOME\scripts\devCheckAll.ps1" }

function sky3 {
    `$env:SKY_HOME = `$global:SkyConfig.sky3
    `$env:FAN_HOME = `$global:SkyConfig.sky3
    `$env:XETO_HOME = `$global:SkyConfig.sky3
    Write-Host 'Switched to SkySpark 3' -ForegroundColor Green
}

function sky4 {
    `$env:SKY_HOME = `$global:SkyConfig.sky4
    `$env:FAN_HOME = `$global:SkyConfig.sky4
    `$env:XETO_HOME = `$global:SkyConfig.sky4
    Write-Host 'Switched to SkySpark 4' -ForegroundColor Green
}

# Directory navigation (zoxide-enhanced)
function dev { Set-Location `$env:DEV_HOME }
function sf { Set-Location `$env:SKYFORGE_ROOT }

# SSH shortcuts
function ssh-aws { ssh aws-sky }
function ssh-unvc { ssh unvc }
function aws-restart { ssh aws-sky 'sudo systemctl restart skyspark4' }

# Utilities
function ll { Get-ChildItem @args | Format-Table -AutoSize }
function la { Get-ChildItem -Force @args | Format-Table -AutoSize }
function reload { . `$PROFILE; Write-Host 'Profile reloaded!' -ForegroundColor Green }

Write-Host 'SkyForge Ready! Type devcheck to validate.' -ForegroundColor Cyan
