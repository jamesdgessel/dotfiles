# Dotfiles Scripts

Utility scripts for managing your dotfiles.

## sync-cursor-config

Backs up your complete `.cursor/` configuration (rules, commands, hooks, mcp) to dotfiles.

### Windows
```powershell
# Backup from active Cursor to dotfiles
.\scripts\sync-cursor-config.ps1

# Install from dotfiles to active Cursor
.\scripts\sync-cursor-config.ps1 -Reverse

# Dry run (preview changes)
.\scripts\sync-cursor-config.ps1 -DryRun
```

### macOS/Linux
```bash
# Backup from active Cursor to dotfiles
./scripts/sync-cursor-config.sh

# Install from dotfiles to active Cursor
./scripts/sync-cursor-config.sh --reverse

# Dry run (preview changes)
./scripts/sync-cursor-config.sh --dry-run
```

Config backed up to: `common/cursor/`

## What Gets Synced

- **Rules** (`rules/*.mdc`) - AI coding standards
- **Commands** (`commands/**/*.md`) - Reusable AI commands
- **Hooks** (`hooks/*.ps1`, `hooks/*.sh`) - Automation scripts
- **Hooks config** (`hooks.json`) - Hook configuration
- **MCP servers** (`mcp.json`) - Model Context Protocol integrations

## Legacy: sync-cursor-rules

Old script for rules only (deprecated - use sync-cursor-config instead):

```powershell
.\scripts\sync-cursor-rules.ps1
```
