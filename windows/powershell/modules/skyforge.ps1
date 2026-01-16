# SkyForge Development Shortcuts

# Environment check
function devcheck {
    & "$env:DEV_HOME\scripts\devCheckAll.ps1"
}

# Version switching
function sky3 {
    if (-not $global:SkyConfig) {
        Write-Host "Config not loaded. Check config.json" -ForegroundColor Red
        return
    }
    $env:SKY_HOME = $global:SkyConfig.sky3
    $env:FAN_HOME = $global:SkyConfig.sky3
    $env:XETO_HOME = $global:SkyConfig.sky3
    Write-Host "Switched to SkySpark 3: $env:SKY_HOME" -ForegroundColor Green
}

function sky4 {
    if (-not $global:SkyConfig) {
        Write-Host "Config not loaded. Check config.json" -ForegroundColor Red
        return
    }
    $env:SKY_HOME = $global:SkyConfig.sky4
    $env:FAN_HOME = $global:SkyConfig.sky4
    $env:XETO_HOME = $global:SkyConfig.sky4
    Write-Host "Switched to SkySpark 4: $env:SKY_HOME" -ForegroundColor Green
}

# Quick directory navigation
function dev { Set-Location $env:DEV_HOME }
function sf { Set-Location $env:SKYFORGE_ROOT }
function cdcode { Set-Location "$env:DEV_HOME\Code" }

# Create new pod
function newpod {
    param(
        [Parameter(Mandatory=$true)]
        [string]$name,
        [switch]$xeto
    )
    
    if ($xeto) {
        & "$env:DEV_HOME\scripts\newpod-xeto.bat" $name
    } else {
        & "$env:DEV_HOME\scripts\newpod-fan.bat" $name
    }
}
