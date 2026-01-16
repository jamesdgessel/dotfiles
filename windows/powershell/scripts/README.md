# Custom Scripts Directory

Drop your custom `.ps1` scripts here. They'll be in your PATH automatically.

## Examples

### Quick Script
Create `hello.ps1`:
```powershell
Write-Host "Hello from custom script!"
```

Then just run:
```powershell
hello
```

### Script with Parameters
Create `deploy-sky.ps1`:
```powershell
param(
    [string]$environment = "test"
)

Write-Host "Deploying to $environment..."
# Your deployment logic
```

Run:
```powershell
deploy-sky -environment prod
```

## Adding to PATH

The `environment.ps1` module automatically adds this directory to PATH, so any `.ps1` file here becomes a command.

## Best Practices

1. **Name clearly** - `restart-service.ps1` not `rs.ps1`
2. **Add help** - Use comments or `Get-Help` format
3. **Handle errors** - Use `try/catch` blocks
4. **Accept parameters** - Make scripts reusable

## Personal vs Shared

- **This folder** - Shared scripts (committed to git)
- **Profile.local.ps1** - Personal shortcuts (gitignored)
- **~/.local/bin/** - Machine-specific scripts (not in dotfiles)
