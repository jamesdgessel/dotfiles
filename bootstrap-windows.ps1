#!/usr/bin/env bash

# SkyForge Dotfiles Bootstrap Script for macOS/Linux

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

echo -e "${CYAN}"
cat << "EOF"
███████╗██╗  ██╗██╗   ██╗███████╗ ██████╗ ██████╗  ██████╗ ███████╗
██╔════╝██║ ██╔╝╚██╗ ██╔╝██╔════╝██╔═══██╗██╔══██╗██╔════╝ ██╔════╝
███████╗█████╔╝  ╚████╔╝ █████╗  ██║   ██║██████╔╝██║  ███╗█████╗  
╚════██║██╔═██╗   ╚██╔╝  ██╔══╝  ██║   ██║██╔══██╗██║   ██║██╔══╝  
███████║██║  ██╗   ██║   ██║     ╚██████╔╝██║  ██║╚██████╔╝███████╗
╚══════╝╚═╝  ╚═╝   ╚═╝   ╚═╝      ╚═════╝ ╚═╝  ╚═╝ ╚═════╝ ╚══════╝

Dotfiles Bootstrap for macOS
EOF
echo -e "${NC}"

# ============================================================================
# PREREQUISITES CHECK
# ============================================================================

echo -e "\n${YELLOW}[1/6] Checking prerequisites...${NC}"

check_command() {
    if command -v "$1" &> /dev/null; then
        echo -e "  ${GREEN}✓${NC} $2"
        return 0
    else
        echo -e "  ${RED}✗${NC} $2 - MISSING"
        return 1
    fi
}

all_good=true
check_command "git" "Git" || all_good=false
check_command "starship" "Starship" || all_good=false
check_command "jq" "jq (JSON processor)" || all_good=false

if [ "$all_good" = false ]; then
    echo -e "\n${RED}Missing tools detected! Install them:${NC}"
    echo -e "${YELLOW}  brew install git starship jq${NC}"
    exit 1
fi

# ============================================================================
# PATHS
# ============================================================================

DOTFILES_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOME_DIR="$HOME"
SSH_DIR="$HOME/.ssh"
SSH_SOCKETS="$SSH_DIR/sockets"

echo -e "\n${YELLOW}[2/6] Setting up directories...${NC}"

mkdir -p "$SSH_DIR"
mkdir -p "$SSH_SOCKETS"
chmod 700 "$SSH_DIR"
chmod 700 "$SSH_SOCKETS"
echo -e "  ${GREEN}✓${NC} Created ~/.ssh and ~/.ssh/sockets"

# ============================================================================
# GIT CONFIGURATION
# ============================================================================

echo -e "\n${YELLOW}[3/6] Configuring Git...${NC}"

if [ -f "$HOME/.gitconfig" ]; then
    cp "$HOME/.gitconfig" "$HOME/.gitconfig.backup"
    echo -e "  ${CYAN}✓${NC} Backed up existing .gitconfig"
fi

cp "$DOTFILES_ROOT/common/git/.gitconfig" "$HOME/.gitconfig"
cp "$DOTFILES_ROOT/common/git/.gitignore_global" "$HOME/.gitignore_global"
echo -e "  ${GREEN}✓${NC} Installed Git config"

# ============================================================================
# SSH CONFIGURATION
# ============================================================================

echo -e "\n${YELLOW}[4/6] Configuring SSH...${NC}"

if [ -f "$SSH_DIR/config" ]; then
    cp "$SSH_DIR/config" "$SSH_DIR/config.backup"
    echo -e "  ${CYAN}!${NC} Backed up existing SSH config"
fi

cp "$DOTFILES_ROOT/common/ssh/config" "$SSH_DIR/config"
chmod 600 "$SSH_DIR/config"
echo -e "  ${GREEN}✓${NC} Installed SSH config"

# ============================================================================
# STARSHIP CONFIGURATION
# ============================================================================

echo -e "\n${YELLOW}[5/6] Configuring Starship...${NC}"

mkdir -p "$HOME/.config"
cp "$DOTFILES_ROOT/common/starship/starship.toml" "$HOME/.config/starship.toml"
echo -e "  ${GREEN}✓${NC} Installed Starship config"

# ============================================================================
# ZSH CONFIGURATION
# ============================================================================

echo -e "\n${YELLOW}[6/6] Configuring Zsh...${NC}"

if [ -f "$HOME/.zshrc" ]; then
    cp "$HOME/.zshrc" "$HOME/.zshrc.backup"
    echo -e "  ${CYAN}✓${NC} Backed up existing .zshrc"
fi

cp "$DOTFILES_ROOT/macos/zsh/.zshrc" "$HOME/.zshrc"
echo -e "  ${GREEN}✓${NC} Installed Zsh config"

# ============================================================================
# COMPLETION
# ============================================================================

echo -e "\n${GREEN}✨ Installation complete!${NC}"
echo -e "\n${CYAN}Next steps:${NC}"
echo "1. Update your email in ~/.gitconfig"
echo "2. Add SSH keys to ~/.ssh/ (see dotfiles/common/ssh/README.md)"
echo "3. Restart your terminal or run: source ~/.zshrc"
echo "4. Run 'devcheck' to validate your environment"
echo ""
echo -e "${CYAN}Documentation:${NC} $DOTFILES_ROOT/README.md"
