# Git Shortcuts

# Basic aliases
function g { git @args }
function gs { git status -sb }
function gst { git status -sb }
function ga { git add @args }
function gaa { git add -A }
function gc { git commit -m @args }
function gco { git checkout @args }
function gb { git branch @args }
function gp { git push @args }
function gpl { git pull @args }
function gll { git log --oneline --graph --decorate --all }
function gd { git diff @args }
function gds { git diff --staged }

# Advanced shortcuts
function gacp {
    param([string]$message)
    if (-not $message) {
        Write-Host "Usage: gacp 'commit message'" -ForegroundColor Yellow
        return
    }
    git add -A
    git commit -m $message
    git push
}

function gcleanup {
    git branch --merged | Where-Object { $_ -notmatch '\*|main|master|develop' } | ForEach-Object { git branch -d $_.Trim() }
}
