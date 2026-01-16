#!/usr/bin/env bash

# Cursor Rules Sync Script for macOS/Linux
# Backs up .cursor/rules to dotfiles repo

DRY_RUN=false
if [ "$1" = "--dry-run" ]; then
    DRY_RUN=true
fi

RULES_SOURCE="$HOME/code-env/Code/skyforge/.cursor/rules"
RULES_DEST="$(dirname "$0")/../backup/cursor-rules"

echo "Syncing Cursor rules..."

if [ ! -d "$RULES_SOURCE" ]; then
    echo "No rules directory found at: $RULES_SOURCE"
    exit 1
fi

mkdir -p "$RULES_DEST"

rule_count=$(find "$RULES_SOURCE" -name "*.mdc" | wc -l)
echo "Found $rule_count rule files"

find "$RULES_SOURCE" -name "*.mdc" | while read -r file; do
    relative_path="${file#$RULES_SOURCE/}"
    dest_path="$RULES_DEST/$relative_path"
    dest_dir=$(dirname "$dest_path")
    
    mkdir -p "$dest_dir"
    
    if [ "$DRY_RUN" = true ]; then
        echo "  [DRY RUN] Would copy: $relative_path"
    else
        cp "$file" "$dest_path"
        echo "  ✓ Synced: $relative_path"
    fi
done

echo ""
echo "Sync complete! Rules backed up to:"
echo "  $RULES_DEST"
