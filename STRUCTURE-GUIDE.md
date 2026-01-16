# Quick Reference: Dotfiles Structure

## Two Approaches Available

### 1. **Monolithic** (Current - Simpler)
Everything in one file. Easy to understand, works fine for most people.

**Files:**
- `windows/powershell/Microsoft.PowerShell_profile.ps1` ← One file, all functions
- `macos/zsh/.zshrc` ← One file, all config

**When to use:** You prefer simplicity, don't mind scrolling through one file.

### 2. **Modular** (Recommended - More Organized)
Break into logical modules. Better for maintenance, clearer organization.

**Structure:**
- `modules/` ← Feature-specific files
- `scripts/` ← Your custom scripts (auto-added to PATH)

**When to use:** You like organization, plan to add many custom scripts.

## Custom Scripts (Both Approaches)

### Windows
Create: `windows/powershell/scripts/my-script.ps1`
```powershell
Write-Host "My custom command"
```
Run: `my-script`

### Mac
Create: `macos/zsh/scripts/my-script.sh`
```bash
#!/bin/bash
echo "My custom command"
```
Make executable: `chmod +x my-script.sh`
Run: `my-script.sh`

The `scripts/` folder is automatically in your PATH!

## Implementation Guides

- **Windows modular:** See `windows/powershell/MODULAR-STRUCTURE.md`
- **Mac modular:** See `macos/MODULAR-STRUCTURE.md`

## Recommended: Start Simple

1. **Use monolithic for now** (already set up)
2. **Drop scripts in `scripts/` folder** when you need quick commands
3. **Refactor to modular later** if it gets messy

You don't need to change anything - the current structure works perfectly fine!

## Answer to Your Question

> "i dont know if i like everything being hard coded in the files"

**You're right!** That's why:
- I created `scripts/` folders for your custom stuff
- They're auto-added to PATH
- Just drop `.ps1` or `.sh` files there
- They become commands immediately

**The profile files** (like git aliases, ssh shortcuts) are meant to be:
- Shared across machines
- Version controlled
- Rarely changed

**Your custom scripts** go in `scripts/` folders:
- Machine-specific
- Changed frequently
- Quick & dirty scripts

This separation is the **best practice** approach.
