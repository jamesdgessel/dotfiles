# See CURSOR-SYNC.md for usage
# Run: .\scripts\Sync-CursorConfig.ps1 -Action status

param(
    [ValidateSet("status", "push", "pull")]
    [string]$Action = "status",
    [switch]$DryRun,
    [switch]$Force
)

$dotfiles = "$PSScriptRoot\..\common\cursor"
$cursor = "$HOME\.cursor"

Write-Host "`n=== Cursor Sync ===" -ForegroundColor Cyan
Write-Host "Dotfiles: $dotfiles"
Write-Host "Cursor:   $cursor`n"

if (-not (Test-Path $dotfiles)) { Write-Host "ERROR: $dotfiles not found" -ForegroundColor Red; exit 1 }
if (-not (Test-Path $cursor)) { Write-Host "ERROR: $cursor not found" -ForegroundColor Red; exit 1 }

function Get-FileList($path) {
    Get-ChildItem $path -Recurse -File | ForEach-Object {
        @{
            Rel = $_.FullName.Substring($path.Length + 1)
            Full = $_.FullName
            Hash = (Get-FileHash $_.FullName -Algorithm MD5).Hash
            Time = $_.LastWriteTime
        }
    }
}

function Compare-FileSets($src, $dst) {
    $srcFiles = Get-FileList $src
    $dstFiles = Get-FileList $dst
    $changes = @{ New = @(); Mod = @(); Del = @() }
    
    foreach ($s in $srcFiles) {
        $d = $dstFiles | Where-Object { $_.Rel -eq $s.Rel }
        if (-not $d) {
            $changes.New += $s.Rel
        } elseif ($s.Hash -ne $d.Hash) {
            $changes.Mod += @{ Path = $s.Rel; SrcNewer = $s.Time -gt $d.Time }
        }
    }
    
    foreach ($d in $dstFiles) {
        if (-not ($srcFiles | Where-Object { $_.Rel -eq $d.Rel })) {
            $changes.Del += $d.Rel
        }
    }
    
    $changes
}

function Sync-FileSet($src, $dst, $changes) {
    $count = 0
    
    foreach ($f in $changes.New) {
        $s = Join-Path $src $f
        $d = Join-Path $dst $f
        $dir = Split-Path $d
        if ($DryRun) { Write-Host "  [DRY] NEW: $f" -ForegroundColor Green }
        else {
            New-Item -ItemType Directory -Path $dir -Force | Out-Null
            Copy-Item $s $d -Force
            Write-Host "  ✓ NEW: $f" -ForegroundColor Green
            $count++
        }
    }
    
    foreach ($m in $changes.Mod) {
        $f = $m.Path
        $s = Join-Path $src $f
        $d = Join-Path $dst $f
        if (-not $Force -and -not $m.SrcNewer) {
            Write-Host "  ! CONFLICT: $f (use -Force)" -ForegroundColor Yellow
            continue
        }
        if ($DryRun) { Write-Host "  [DRY] MOD: $f" -ForegroundColor Yellow }
        else {
            Copy-Item $s $d -Force
            Write-Host "  ✓ MOD: $f" -ForegroundColor Yellow
            $count++
        }
    }
    
    foreach ($f in $changes.Del) {
        $d = Join-Path $dst $f
        if ($DryRun) { Write-Host "  [DRY] DEL: $f" -ForegroundColor Red }
        elseif ($Force) {
            Remove-Item $d -Force
            Write-Host "  ✓ DEL: $f" -ForegroundColor Red
            $count++
        }
        else { Write-Host "  ! SKIP DEL: $f (use -Force)" -ForegroundColor Red }
    }
    
    $count
}

switch ($Action) {
    "status" {
        $push = Compare-FileSets $dotfiles $cursor
        Write-Host "PUSH (dotfiles → cursor):" -ForegroundColor Cyan
        Write-Host "  New: $($push.New.Count)  Mod: $($push.Mod.Count)  Del: $($push.Del.Count)`n"
        
        $pull = Compare-FileSets $cursor $dotfiles
        Write-Host "PULL (cursor → dotfiles):" -ForegroundColor Cyan
        Write-Host "  New: $($pull.New.Count)  Mod: $($pull.Mod.Count)  Del: $($pull.Del.Count)`n"
        
        Write-Host "Run with -Action push or -Action pull" -ForegroundColor Gray
    }
    "push" {
        Write-Host "Syncing dotfiles → cursor..." -ForegroundColor Yellow
        $changes = Compare-FileSets $dotfiles $cursor
        $synced = Sync-FileSet $dotfiles $cursor $changes
        Write-Host "`n✓ Synced $synced files" -ForegroundColor Green
    }
    "pull" {
        Write-Host "Syncing cursor → dotfiles..." -ForegroundColor Yellow
        $changes = Compare-FileSets $cursor $dotfiles
        $synced = Sync-FileSet $cursor $dotfiles $changes
        Write-Host "`n✓ Synced $synced files" -ForegroundColor Green
    }
}
