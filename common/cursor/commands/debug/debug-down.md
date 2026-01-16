# Command: Debug Down

## Goal
Remove all debug instrumentation from ${target} that was added during troubleshooting—console logs, timing markers, stack traces, debug comments.

## Inputs
- Target: ${file|directory|feature} (optional—if blank, search entire workspace)
- Marker: ${debug_prefix} (optional—defaults to `DEBUG:`, `[DEBUG]`, `console.`)

## Steps
1. **Scan for debug artifacts.** Search ${target} for:
   - Lines with `${marker}` prefix/suffix
   - `console.log/warn/error/trace/time/timeEnd/group/groupEnd`
   - Debug-only comments (e.g. `// DEBUG:`, `/* DEBUG */`)
   - Temp variables named like `_debug`, `debugInfo`, etc.
2. **Review matches.** Filter out:
   - Legitimate prod logging (error tracking, audit logs)
   - Test files (unless specifically requested)
   - Third-party code (node_modules, vendor)
3. **Remove cleanly:**
   - Delete entire debug lines
   - Restore any commented-out code that was bypassed for debugging
   - Fix indentation/whitespace artifacts
4. **Verify clean build:** Check no broken references, syntax errors, orphaned variables

## Output
- List of files cleaned (file | lines removed)
- **Verification**: confirm no lingering debug code via `grep -i "debug\|console\."` (or equivalent)

## Guardrails
- **Never remove:**
  - Error handling (try/catch with logging)
  - Production telemetry/monitoring
  - User-facing messages
- If unsure whether a log is prod vs debug, **ask before removing**
- Preserve legitimate `console.error()` in error handlers
- If ${target} is workspace-wide, **show preview** before bulk delete

