# Cursor Configuration

Your Cursor IDE rules, commands, hooks, and MCP servers backed up from `.cursor/`.

## What's Included

### Rules (`rules/`)
AI coding agent rules that enforce your development standards:
- **Code Quality**: clean-code, modular, monoliths, organization
- **Performance**: performance, reuse-first
- **Process**: plan-first, milestones, no-build-commands
- **Language-Specific**: axon-syntax, axon-functions, axon-patterns, trio-syntax
- **Meta**: meta-config (for managing rules themselves)

### Commands (`commands/`)
Reusable AI commands organized by category:
- **Implement**: feature, minimal, comprehensive
- **Refactor**: general, breakdown, modular, organize, reusable
- **Debug**: debug-issue, debug-up, debug-down
- **Review**: code, spec, security-review, security-audit, lint-fix, lint-suite
- **Tests**: write-unit-tests, run-all-tests-and-fix
- **Git**: create-pr, generate-pr-description, address-github-pr-comments, fix-git-issues
- **Docs**: add-documentation, generate-api-docs
- **Other**: onboard-new-developer, add-error-handling, light-review-existing-diffs

### Hooks (`hooks/`)
Automation that runs before/after Cursor actions:
- `block-build-commands.ps1` - Prevents AI from running build/test commands
- Configured in `hooks.json`

### MCP Servers (`mcp.json`)
Model Context Protocol integrations:
- **Linear** - Issue tracking integration

## Installation

The bootstrap scripts will copy these to the appropriate locations:

### Windows
```
%USERPROFILE%\.cursor\
├── rules\
├── commands\
├── hooks\
├── hooks.json
└── mcp.json
```

### macOS
```
~/.cursor/
├── rules/
├── commands/
├── hooks/
├── hooks.json
└── mcp.json
```

## Syncing Updates

When you add/modify rules or commands in your active Cursor config, sync them back:

```powershell
# Windows - Manual copy
cp -Recurse $env:USERPROFILE\.cursor\rules Internal\dotfiles\common\cursor\rules
cp -Recurse $env:USERPROFILE\.cursor\commands Internal\dotfiles\common\cursor\commands
cp $env:USERPROFILE\.cursor\hooks.json Internal\dotfiles\common\cursor\
cp $env:USERPROFILE\.cursor\mcp.json Internal\dotfiles\common\cursor\

# Mac
cp -R ~/.cursor/rules ~/code-env/Code/skyforge/Internal/dotfiles/common/cursor/rules
cp -R ~/.cursor/commands ~/code-env/Code/skyforge/Internal/dotfiles/common/cursor/commands
cp ~/.cursor/hooks.json ~/code-env/Code/skyforge/Internal/dotfiles/common/cursor/
cp ~/.cursor/mcp.json ~/code-env/Code/skyforge/Internal/dotfiles/common/cursor/
```

Or use the existing rules sync script (will be updated to include commands/hooks):
```powershell
.\scripts\sync-cursor-config.ps1
```

## Customization

### Adding New Rules
1. Create `.mdc` file in `rules/`
2. Follow format from existing rules
3. Test in active Cursor config
4. Sync back to dotfiles

### Adding New Commands
1. Create `.md` file in appropriate `commands/` subdirectory
2. Use command template format
3. Test functionality
4. Sync back to dotfiles

### Adding MCP Servers
Edit `mcp.json`:
```json
{
  "mcpServers": {
    "your-server": {
      "command": "node",
      "args": ["path/to/server.js"]
    }
  }
}
```

### Adding Hooks
1. Create hook script in `hooks/`
2. Register in `hooks.json`
3. Test behavior

## Rule Highlights

### High-Impact Rules
- **no-build-commands** - Prevents running build/test commands (enforced by hook)
- **plan-first** - Requires planning before implementation
- **monoliths** - Enforces 200 line file limit
- **modular** - Ensures composable, reusable code

### Language-Specific
- **axon-syntax** - Axon scripting language rules
- **axon-functions** - Common Axon function reference
- **axon-patterns** - Axon best practices
- **trio-syntax** - Trio data format rules

## Command Highlights

### Daily Use
- `@implement/minimal` - Minimal implementation approach
- `@refactor/modular` - Make code more modular
- `@review/code` - Code review
- `@git/create-pr` - Generate PR with description

### Problem Solving
- `@debug/debug-issue` - Systematic debugging
- `@fix/fix-compile-errors` - Fix compilation issues
- `@tests/write-unit-tests` - Generate tests

## Security Note

These configs may reference your project structure and patterns. Review before sharing publicly.

## See Also

- [Cursor Documentation](https://cursor.sh/docs)
- [MCP Protocol](https://modelcontextprotocol.io/)
- Project rules in `.cursor/rules/` for skyforge-specific configs
