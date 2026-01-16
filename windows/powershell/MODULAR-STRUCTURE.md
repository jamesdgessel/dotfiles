# Modular PowerShell Profile Structure

Instead of one giant profile file, break it into logical modules.

## Structure

```
windows/powershell/
├── Profile.ps1              ← Main entry point
├── modules/                 ← Feature modules
│   ├── environment.ps1     ← Paths, DEV_HOME
│   ├── prompt.ps1          ← Starship, Zoxide
│   ├── git.ps1            ← Git shortcuts
│   ├── skyforge.ps1       ← SkyForge commands
│   ├── ssh.ps1            ← SSH shortcuts
│   └── utilities.ps1      ← General utils
├── scripts/                ← Your custom scripts (in PATH)
│   └── README.md
└── Profile.local.ps1       ← Personal overrides (gitignored)
```

## Benefits

1. **Modular** - Each feature in its own file
2. **Discoverable** - Easy to find where things are defined
3. **Extensible** - Add new modules easily
4. **Maintainable** - Changes isolated to specific files
5. **PATH-based** - Drop scripts in `scripts/` folder, they just work

## Quick Scripts

Want a new command? Just create `scripts/mycommand.ps1`:

```powershell
# scripts/mycommand.ps1
Write-Host "My custom command!"
```

Then run: `mycommand`

## Profile.ps1 (Main Entry)

```powershell
# Load all modules
. "$PSScriptRoot\modules\environment.ps1"
. "$PSScriptRoot\modules\prompt.ps1"
. "$PSScriptRoot\modules\git.ps1"
. "$PSScriptRoot\modules\skyforge.ps1"
. "$PSScriptRoot\modules\ssh.ps1"
. "$PSScriptRoot\modules\utilities.ps1"

# Personal overrides
if (Test-Path "$PSScriptRoot\Profile.local.ps1") {
    . "$PSScriptRoot\Profile.local.ps1"
}
```

## To Implement

Since `.ps1` files are blocked by cursorignore, create these files manually or via terminal.

See individual module templates in this README below.

---

## Module Templates

### environment.ps1
```powershell
$env:DEV_HOME = 'C:\Users\SkyForge\code-env'
$env:SKYFORGE_ROOT = "$env:DEV_HOME\Code\skyforge"

$configPath = "$env:DEV_HOME\scripts\config.json"
if (Test-Path $configPath) {
    $global:SkyConfig = Get-Content $configPath | ConvertFrom-Json
}

# Add scripts to PATH
$scriptsPath = "$PSScriptRoot\..\scripts"
if ($env:PATH -notlike "*$scriptsPath*") {
    $env:PATH = "$env:PATH;$scriptsPath"
}
```

### prompt.ps1
```powershell
Invoke-Expression (&starship init powershell)
Invoke-Expression (& { (zoxide init powershell | Out-String) })
```

### git.ps1
```powershell
function g { git @args }
function gs { git status -sb }
function ga { git add @args }
function gaa { git add -A }
function gc { git commit -m @args }
function gco { git checkout @args }
function gp { git push @args }
function gll { git log --oneline --graph --decorate --all }

function gacp {
    param([string]$message)
    git add -A; git commit -m $message; git push
}
```

### skyforge.ps1
```powershell
function devcheck { & "$env:DEV_HOME\scripts\devCheckAll.ps1" }
function sky3 {
    $env:SKY_HOME = $global:SkyConfig.sky3
    Write-Host "Switched to SkySpark 3" -ForegroundColor Green
}
function sky4 {
    $env:SKY_HOME = $global:SkyConfig.sky4
    Write-Host "Switched to SkySpark 4" -ForegroundColor Green
}
function dev { Set-Location $env:DEV_HOME }
function sf { Set-Location $env:SKYFORGE_ROOT }
```

### ssh.ps1
```powershell
function ssh-aws { ssh aws-sky }
function ssh-unvc { ssh unvc }
function aws-restart {
    ssh aws-sky "sudo systemctl restart skyspark4"
}
```

### utilities.ps1
```powershell
function ll { Get-ChildItem @args | Format-Table -AutoSize }
function reload { . $PROFILE; Write-Host "Reloaded!" -ForegroundColor Green }
```

## Implementation Steps

1. Create `modules/` folder
2. Create each module file from templates above
3. Update main `Profile.ps1` to source them
4. Test by running `. $PROFILE`

Your `scripts/` folder is now in PATH - any `.ps1` file there becomes a command!
