# Optional Enhancements

Beyond the core dotfiles, these tools can supercharge your terminal experience.

## Already Installed ✓

- **Starship** - Cross-shell prompt
- **Zoxide** - Smart directory jumping ([guide](./zoxide-guide.md))
- **Chezmoi** - Encrypted dotfiles manager

## Recommended Additions

### File Navigation & Search

```powershell
# Windows
winget install BurntSushi.ripgrep.MSVC    # Fast grep (rg)
winget install sharkdp.fd                 # Fast find (fd)
winget install sharkdp.bat                # Cat with syntax highlighting
winget install junegunn.fzf               # Fuzzy finder (works with zoxide)

# Mac
brew install ripgrep fd bat fzf
```

**What they do:**
- `rg "pattern"` - Search file contents (10-100x faster than grep)
- `fd "filename"` - Find files (faster than find)
- `bat file.ts` - View files with syntax highlighting
- `fzf` - Interactive fuzzy search (enhances zoxide)

### Git Diff Tool

```powershell
# Windows
winget install dandavison.delta

# Mac
brew install git-delta
```

Already configured in your `.gitconfig` - gives beautiful side-by-side diffs.

### Terminal Multiplexer (Mac/Linux)

```bash
# Mac
brew install tmux

# Keeps sessions alive when disconnected
# Great for remote server work
```

### Better LS

```powershell
# Windows
winget install eza-community.eza

# Mac  
brew install eza
```

Modern `ls` replacement with icons, git status, tree view.

## Usage After Installation

### Ripgrep (rg)
```bash
# Your .zshrc/.profile already aliases grep to rg if available
rg "TODO"                    # Search all files
rg "function.*sky" --type ts # Search TypeScript files
rg "export" src/             # Search in directory
```

### Fd (find replacement)
```bash
fd config           # Find files with "config" in name
fd "\.ts$"          # Find all TypeScript files
fd -t d skyforge    # Find directories only
```

### Bat (cat replacement)
```bash
# Already aliased in macOS profile
bat README.md       # Syntax highlighted output
bat -A file.txt     # Show hidden characters
```

### FZF (fuzzy finder)
```bash
# Integrates with zoxide
zi sky              # Interactive directory picker

# Also works with:
ctrl+r              # Fuzzy command history
ctrl+t              # Fuzzy file picker
alt+c               # Fuzzy directory picker
```

### Delta (git diffs)
```bash
git diff            # Automatically uses delta (already configured)
git log -p          # Pretty commit diffs
git show            # Syntax highlighted changes
```

### Eza (better ls)
```bash
eza -l              # Long format
eza -la             # Include hidden
eza --tree          # Tree view
eza --git           # Show git status
```

## All Installed?

Update your profile to use them:

```powershell
# Windows PowerShell
if (Get-Command rg -ErrorAction SilentlyContinue) { Set-Alias grep rg }
if (Get-Command fd -ErrorAction SilentlyContinue) { Set-Alias find fd }
if (Get-Command bat -ErrorAction SilentlyContinue) { Set-Alias cat bat }
if (Get-Command eza -ErrorAction SilentlyContinue) { Set-Alias ls eza }
```

Your macOS `.zshrc` already has these conditionally configured!

## Priority Order

If you only install a few, start with:
1. **ripgrep** (rg) - Daily use for code search
2. **fzf** - Makes zoxide interactive
3. **bat** - Better file viewing
4. **delta** - Prettier git diffs
5. **fd** - If you often search for files
6. **eza** - Nice to have, visual upgrade

All optional - your dotfiles work perfectly without them!
