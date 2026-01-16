# SkyForge macOS Zsh Configuration
# Fast startup optimized for development
# Location: ~/.zshrc

# ============================================================================
# PERFORMANCE: Measure startup time (comment out after optimization)
# ============================================================================

# zmodload zsh/zprof  # Uncomment + run 'zprof' at end to profile

# ============================================================================
# ENVIRONMENT SETUP
# ============================================================================

export DEV_HOME="$HOME/code-env"
export SKYFORGE_ROOT="$DEV_HOME/Code/skyforge"

# Load config if exists
if [[ -f "$DEV_HOME/scripts/config.json" ]]; then
    export SKY_HOME=$(jq -r '.sky3' "$DEV_HOME/scripts/config.json")
    export FAN_HOME="$SKY_HOME"
    export XETO_HOME="$SKY_HOME"
fi

# ============================================================================
# HISTORY
# ============================================================================

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000

setopt HIST_IGNORE_ALL_DUPS  # Don't save duplicates
setopt HIST_FIND_NO_DUPS     # Don't show duplicates in search
setopt INC_APPEND_HISTORY    # Write immediately
setopt SHARE_HISTORY         # Share across sessions

# ============================================================================
# COMPLETION SYSTEM (optimized)
# ============================================================================

# Only regenerate once per day
autoload -Uz compinit
if [[ -n ~/.zcompdump(#qN.mh+24) ]]; then
    compinit
else
    compinit -C
fi

# ============================================================================
# STARSHIP PROMPT
# ============================================================================

eval "$(starship init zsh)"

# ============================================================================
# ZOXIDE (smart cd)
# ============================================================================

if command -v zoxide &> /dev/null; then
    eval "$(zoxide init zsh)"
fi

# ============================================================================
# GIT ALIASES
# ============================================================================

alias g='git'
alias gs='git status -sb'
alias gst='git status -sb'
alias ga='git add'
alias gaa='git add -A'
alias gc='git commit -m'
alias gco='git checkout'
alias gb='git branch'
alias gp='git push'
alias gpl='git pull'
alias gll='git log --oneline --graph --decorate --all'
alias gd='git diff'
alias gds='git diff --staged'

# Advanced git functions
gacp() {
    git add -A
    git commit -m "$1"
    git push
}

gcleanup() {
    git branch --merged | grep -v '\*\|main\|master\|develop' | xargs -n 1 git branch -d
}

# ============================================================================
# SKYFORGE SHORTCUTS
# ============================================================================

# Quick environment check
devcheck() {
    pwsh "$DEV_HOME/scripts/devCheckAll.ps1"
}

# Version switching
sky3() {
    export SKY_HOME=$(jq -r '.sky3' "$DEV_HOME/scripts/config.json")
    export FAN_HOME="$SKY_HOME"
    export XETO_HOME="$SKY_HOME"
    echo "Switched to SkySpark 3: $SKY_HOME"
}

sky4() {
    export SKY_HOME=$(jq -r '.sky4' "$DEV_HOME/scripts/config.json")
    export FAN_HOME="$SKY_HOME"
    export XETO_HOME="$SKY_HOME"
    echo "Switched to SkySpark 4: $SKY_HOME"
}

# Quick directory navigation
alias dev='cd $DEV_HOME'
alias sf='cd $SKYFORGE_ROOT'
alias code='cd $DEV_HOME/Code'

# Create new pod
newpod() {
    local name="$1"
    local type="${2:-fan}"
    
    if [[ "$type" == "xeto" ]]; then
        "$DEV_HOME/scripts/newpod-xeto.sh" "$name"
    else
        "$DEV_HOME/scripts/newpod-fan.sh" "$name"
    fi
}

# ============================================================================
# SSH SHORTCUTS
# ============================================================================

alias ssh-aws='ssh aws-sky'
alias ssh-unvc='ssh unvc'

aws-restart() {
    echo "Restarting SkySpark on AWS..."
    ssh aws-sky "sudo systemctl restart skyspark4"
    echo "Restart complete!"
}

# ============================================================================
# UTILITIES
# ============================================================================

# Enhanced ls (use eza if available, else ls with colors)
if command -v eza &> /dev/null; then
    alias ls='eza'
    alias ll='eza -l'
    alias la='eza -la'
    alias lt='eza --tree'
else
    alias ls='ls --color=auto'
    alias ll='ls -lh'
    alias la='ls -lah'
fi

# Use bat instead of cat if available
if command -v bat &> /dev/null; then
    alias cat='bat'
fi

# Use ripgrep instead of grep if available
if command -v rg &> /dev/null; then
    alias grep='rg'
fi

# Quick edit zshrc
alias zshconfig='$EDITOR ~/.zshrc'
alias reload='source ~/.zshrc && echo "Zsh config reloaded!"'

# Find files
alias ff='find . -name'

# Quick note taking
note() {
    local note_file="$HOME/notes.txt"
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $*" >> "$note_file"
    echo "Note saved!"
}

# System info
alias sysinfo='system_profiler SPHardwareDataType SPSoftwareDataType'

# ============================================================================
# AWS CLI HELPERS
# ============================================================================

# List AWS profiles
aws-profiles() {
    if [[ -f "$HOME/.aws/credentials" ]]; then
        grep '^\[' "$HOME/.aws/credentials"
    fi
}

# Switch AWS profile
aws-profile() {
    export AWS_PROFILE="$1"
    echo "AWS Profile set to: $1"
}

# ============================================================================
# HOMEBREW (macOS)
# ============================================================================

if [[ -f "/opt/homebrew/bin/brew" ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# ============================================================================
# LAZY LOADING (for slow tools)
# ============================================================================

# NVM lazy loading (if using Node Version Manager)
if [[ -s "$HOME/.nvm/nvm.sh" ]]; then
    export NVM_DIR="$HOME/.nvm"
    
    # Lazy load nvm
    nvm() {
        unset -f nvm
        [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
        nvm "$@"
    }
    
    node() {
        unset -f node
        [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
        node "$@"
    }
fi

# ============================================================================
# PERSONAL OVERRIDES (gitignored)
# ============================================================================

if [[ -f "$HOME/.zshrc.local" ]]; then
    source "$HOME/.zshrc.local"
fi

# ============================================================================
# STARTUP COMPLETION
# ============================================================================

echo "SkyForge Environment Ready! Type 'devcheck' to validate setup."

# Show profiling results (uncomment if profiling)
# zprof
