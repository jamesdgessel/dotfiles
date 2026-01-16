#!/usr/bin/env bash

# Sync Cursor Configuration
# Backs up .cursor/ config (rules, commands, hooks, mcp) to dotfiles

DRY_RUN=false
REVERSE=false

while [[ $# -gt 0 ]]; do
    case $1 in
        --dry-run) DRY_RUN=true; shift ;;
        --reverse) REVERSE=true; shift ;;
        *) echo "Unknown option: $1"; exit 1 ;;
    esac
done

CURSOR_SOURCE="$HOME/.cursor"
CURSOR_DEST="$(dirname "$0")/../common/cursor"

sync_files() {
    local src_root=$1
    local dst_root=$2
    local rel_path=$3
    local filter=$4
    
    local src_path="$src_root/$rel_path"
    local dst_path="$dst_root/$rel_path"
    
    if [ ! -d "$src_path" ]; then
        echo "  [SKIP] $rel_path not found"
        return
    fi
    
    local count=$(find "$src_path" -name "$filter" -type f | wc -l)
    echo "  Found $count files in $rel_path"
    
    find "$src_path" -name "$filter" -type f | while read -r file; do
        local relative="${file#$src_path/}"
        local dest_file="$dst_path/$relative"
        local dest_dir=$(dirname "$dest_file")
        
        mkdir -p "$dest_dir"
        
        if [ "$DRY_RUN" = true ]; then
            echo "    [DRY] $relative"
        else
            cp "$file" "$dest_file"
            echo "    ✓ $relative"
        fi
    done
}

if [ "$REVERSE" = true ]; then
    echo "Installing Cursor config from dotfiles..."
    SRC="$CURSOR_DEST"
    DST="$CURSOR_SOURCE"
else
    echo "Backing up Cursor config to dotfiles..."
    SRC="$CURSOR_SOURCE"
    DST="$CURSOR_DEST"
fi

# Sync directories
sync_files "$SRC" "$DST" "rules" "*.mdc"
sync_files "$SRC" "$DST" "commands" "*.md"
sync_files "$SRC" "$DST" "hooks" "*.sh"

# Sync individual files
for file in hooks.json mcp.json; do
    src_file="$SRC/$file"
    dst_file="$DST/$file"
    
    if [ -f "$src_file" ]; then
        if [ "$DRY_RUN" = true ]; then
            echo "  [DRY] $file"
        else
            cp "$src_file" "$dst_file"
            echo "  ✓ $file"
        fi
    else
        echo "  [SKIP] $file not found"
    fi
done

if [ "$REVERSE" = true ]; then
    echo ""
    echo "Cursor config installed from dotfiles!"
    echo "Restart Cursor to apply changes."
else
    echo ""
    echo "Cursor config backed up to dotfiles!"
    echo "Location: $CURSOR_DEST"
fi
