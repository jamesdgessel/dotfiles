# Modular Zsh Structure

Break the monolithic `.zshrc` into modular components.

## Recommended Structure

```
macos/zsh/
├── .zshrc                  ← Main entry (loads modules)
├── modules/
│   ├── environment.zsh    ← Paths, DEV_HOME
│   ├── history.zsh        ← History settings
│   ├── completion.zsh     ← Completion system
│   ├── prompt.zsh         ← Starship, Zoxide
│   ├── git.zsh           ← Git aliases
│   ├── skyforge.zsh      ← SkyForge shortcuts
│   ├── ssh.zsh           ← SSH shortcuts
│   └── utilities.zsh     ← General utilities
├── scripts/               ← Custom scripts (add to PATH)
│   └── README.md
└── .zshrc.local          ← Personal overrides (gitignored)
```

## Benefits

Same as PowerShell version:
- **Modular** - One feature per file
- **Discoverable** - Easy to find definitions
- **Extensible** - Drop new modules in
- **PATH-based** - Scripts folder for quick additions

## Main .zshrc

```zsh
# Source all modules
for module in $HOME/.config/zsh/modules/*.zsh; do
    source "$module"
done

# Personal overrides
[ -f ~/.zshrc.local ] && source ~/.zshrc.local

echo "SkyForge Ready! Type 'devcheck' to validate."
```

## Module Templates

### environment.zsh
```zsh
export DEV_HOME="$HOME/code-env"
export SKYFORGE_ROOT="$DEV_HOME/Code/skyforge"

if [[ -f "$DEV_HOME/scripts/config.json" ]]; then
    export SKY_HOME=$(jq -r '.sky3' "$DEV_HOME/scripts/config.json")
    export FAN_HOME="$SKY_HOME"
    export XETO_HOME="$SKY_HOME"
fi

# Add scripts to PATH
export PATH="$DEV_HOME/scripts:$HOME/.config/zsh/scripts:$PATH"
```

### history.zsh
```zsh
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_ALL_DUPS INC_APPEND_HISTORY SHARE_HISTORY
```

### completion.zsh
```zsh
autoload -Uz compinit
if [[ -n ~/.zcompdump(#qN.mh+24) ]]; then
    compinit
else
    compinit -C
fi
```

### prompt.zsh
```zsh
eval "$(starship init zsh)"
command -v zoxide &> /dev/null && eval "$(zoxide init zsh)"
```

### git.zsh
```zsh
alias g='git'
alias gs='git status -sb'
alias ga='git add'
alias gaa='git add -A'
alias gc='git commit -m'
alias gco='git checkout'
alias gp='git push'
alias gll='git log --oneline --graph --decorate --all'

gacp() {
    git add -A && git commit -m "$1" && git push
}
```

### skyforge.zsh
```zsh
devcheck() { pwsh "$DEV_HOME/scripts/devCheckAll.ps1"; }
sky3() { export SKY_HOME=$(jq -r '.sky3' "$DEV_HOME/scripts/config.json"); }
sky4() { export SKY_HOME=$(jq -r '.sky4' "$DEV_HOME/scripts/config.json"); }

alias dev='cd $DEV_HOME'
alias sf='cd $SKYFORGE_ROOT'
```

### ssh.zsh
```zsh
alias ssh-aws='ssh aws-sky'
alias ssh-unvc='ssh unvc'

aws-restart() {
    ssh aws-sky "sudo systemctl restart skyspark4"
}
```

### utilities.zsh
```zsh
# Enhanced ls
if command -v eza &> /dev/null; then
    alias ls='eza'
    alias ll='eza -l'
    alias la='eza -la'
fi

# Reload
alias reload='source ~/.zshrc && echo "Reloaded!"'

# Quick notes
note() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $*" >> "$HOME/notes.txt"
    echo "Note saved!"
}
```

## Creating the Structure

Since the monolithic `.zshrc` already exists, you can either:

1. **Keep existing** for now (it works)
2. **Refactor gradually** - Move one section at a time to modules
3. **Start fresh** - Use modular structure for new machines

The choice is yours - both approaches are valid. The modular version is just cleaner for long-term maintenance.
