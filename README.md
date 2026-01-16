# SkyForge Dotfiles

Cross-platform development environment configuration for Windows + macOS.

## Features

- **Unified prompt** with Starship (same on Windows PowerShell & Mac Zsh)
- **Git superpowers** with high-impact aliases
- **SSH multiplexing** for instant reconnects to remote servers
- **SkyForge-specific** shortcuts for SkySpark, Fantom, Xeto workflows
- **Secrets management** with chezmoi encryption
- **Lazy-loaded shells** optimized for <100ms startup

## Quick Start

### Windows (PowerShell 7+)

```powershell
# Clone this repo if not already in skyforge monorepo
cd C:\Users\SkyForge\code-env\Code\skyforge\Internal\dotfiles

# Run bootstrap
.\install.ps1
```

### macOS

```bash
# Clone this repo if not already in skyforge monorepo
cd ~/code-env/Code/skyforge/Internal/dotfiles

# Run bootstrap
./install.sh
```

## What Gets Configured

### Git
- Fast aliases: `st`, `co`, `ll`, `acp`, `cleanup`
- Better diffs with delta (if installed)
- Global gitignore
- Conditional includes for work vs personal

### SSH
- Connection multiplexing (ControlMaster)
- Named hosts: `aws-sky`, `unvc-server`
- 10-minute persistent connections
- Optimized ciphers and key exchange

### Shell
- **PowerShell**: Custom profile with SkyForge aliases
- **Zsh**: Optimized .zshrc with lazy-loading
- **Starship**: Shows git status, AWS profile, execution time, language versions

### SkyForge Tools
- `devcheck` - Run environment validation
- `sky3` / `sky4` - Quick version switching
- `aws-restart` - SSH + restart SkySpark
- `newpod` - Create new Fantom/Xeto pods

## Structure

```
dotfiles/
├── common/          # Cross-platform configs
│   ├── git/
│   ├── ssh/
│   └── starship/
├── windows/         # PowerShell configs
├── macos/           # Zsh configs
├── shared/          # Shared aliases/functions
└── private/         # Encrypted secrets (gitignored)
```

## Managing Secrets

Uses **chezmoi** for encrypted file management:

```bash
# Add encrypted file
chezmoi add --encrypt ~/.ssh/config

# Edit encrypted file
chezmoi edit ~/.ssh/config

# Apply changes
chezmoi apply
```

## Cursor Rules Sync

Backup your `.cursor/rules` to this repo:

```powershell
# Windows
.\windows\cursor\sync-rules.ps1

# Mac
./macos/cursor/sync-rules.sh
```

## Customization

### Add Personal Aliases

Edit `shared/personal-aliases.txt` (gitignored) for machine-specific shortcuts.

### Override Settings

Create `*.local` files (gitignored) to override defaults without committing.

## Updating

```bash
# Pull latest changes
git pull

# Re-run install script
./install.sh  # or install.ps1
```

## Tools Required

### Both Platforms
- [Starship](https://starship.rs/) - Cross-shell prompt
- [chezmoi](https://chezmoi.io/) - Dotfile manager
- Git 2.30+

### Windows
- [PowerShell 7+](https://github.com/PowerShell/PowerShell)

### macOS
- Zsh (built-in)
- Homebrew (recommended)

## Optional Enhancements

- [delta](https://github.com/dandavison/delta) - Better git diffs
- [ripgrep](https://github.com/BurntSushi/ripgrep) - Fast search
- [fd](https://github.com/sharkdp/fd) - Fast find
- [bat](https://github.com/sharkdp/bat) - Cat with syntax highlighting

## Troubleshooting

### PowerShell Profile Not Loading
```powershell
# Check execution policy
Get-ExecutionPolicy

# Set to RemoteSigned if needed
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### SSH Multiplexing Not Working
```bash
# Create socket directory
mkdir -p ~/.ssh/sockets
chmod 700 ~/.ssh/sockets

# Test connection
ssh -v your-host
```

### Starship Not Showing
```bash
# Verify installation
starship --version

# Check shell init
# PowerShell: Should have "Invoke-Expression (&starship init powershell)"
# Zsh: Should have "eval $(starship init zsh)"
```

## License

MIT - Use freely for personal or commercial projects.
