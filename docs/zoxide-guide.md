# Zoxide Usage Guide

**Zoxide** = Smart `cd` that learns your most-used directories.

## Basic Usage

Instead of typing full paths, just use part of the directory name:

```bash
# Traditional cd
cd C:\Users\SkyForge\code-env\Code\skyforge

# With zoxide (after visiting once)
z skyforge    # or even just 'z sky'
```

## Commands

| Command | Description |
|---------|-------------|
| `z <dir>` | Jump to directory (partial match) |
| `zi <query>` | Interactive search with fzf |
| `z -` | Jump to previous directory |
| `zoxide query <dir>` | See where z would take you |
| `zoxide remove <path>` | Remove from database |

## Examples

```powershell
# After using these directories a few times:
z dev          # → C:\Users\SkyForge\code-env
z sf           # → C:\Users\SkyForge\code-env\Code\skyforge  
z tools        # → C:\Users\SkyForge\code-env\Code\skyforge\Tools
z unvc         # → C:\Users\SkyForge\code-env\Code\skyforge\Clients\unvc

# Works with partial matches
z sky          # → Most frequently used dir with "sky" in path
z on           # → Might jump to Ontologent or Internal depending on usage

# Interactive search (if fzf installed)
zi forge       # Shows list of all matches, arrow keys to select
```

## How It Learns

Zoxide tracks:
1. **Frequency** - How often you visit
2. **Recency** - When you last visited
3. **Frecency** - Smart combo of both

The more you `cd` to a directory, the higher it ranks.

## Tips

1. **Use short queries** - `z dot` instead of full path
2. **Let it learn** - Visit directories normally at first
3. **Combine with tab** - `z sky<tab>` shows matches
4. **Check ranking** - `zoxide query -l` shows all tracked dirs

## Integration with Your Workflow

```powershell
# Quick jumps (after learning)
z dev          # Jump to DEV_HOME
z ref          # Jump to Reference
z client       # Jump to Clients
z tool         # Jump to Tools

# Still works with functions
dev            # Your custom function (exact path)
z dev          # Zoxide (learned path)
```

## Optional: Install fzf for Interactive Mode

```powershell
# Windows
winget install fzf

# Then use 'zi' for interactive fuzzy search
zi sky
```

## Statistics

```bash
# See your most-used directories
zoxide query -l

# See score for specific dir
zoxide query -s skyforge
```

Zoxide becomes more useful the more you use it. Start jumping!
