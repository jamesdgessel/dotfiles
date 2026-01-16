# Command: Debug Up

## Goal
Add comprehensive debugging instrumentation to ${target} for troubleshooting—console logging, stack traces, state snapshots, timing markers.

## Inputs
- Target: ${file|function|feature|workflow}
- Scope: ${path_or_glob} (optional—if blank, infer from context)
- Focus: ${specific_issue} (optional—what behavior to track)

## Steps
1. **Analyze target.** Identify:
   - Entry/exit points
   - Decision branches (if/switch/loops)
   - State mutations
   - Async operations
   - Error-prone sections
2. **Add logging strategically:**
   - Function entry: params, caller context
   - Decision points: branch taken + conditions
   - State changes: before/after values
   - Async: start/complete/error with timing
   - Critical operations: inputs/outputs/side effects
3. **Add markers:**
   - Timing: `console.time()/timeEnd()` for perf bottlenecks
   - Stack traces: `console.trace()` at mystery call sites
   - Groups: `console.group()` for nested flow visibility
4. **Tag all additions:** Use consistent prefix (e.g. `DEBUG:`, `[DEBUG]`) so `debug-down` can find them
5. **Test locally:** Run ${target} to verify logs fire correctly

## Output
- Modified files with debug instrumentation
- **Quick reference** table:
  - File | Lines added | What it tracks
- **Usage notes:** How to trigger/read the debug output

## Guardrails
- **Tag every addition** with `DEBUG:` or `[DEBUG]` prefix
- Use `console.log/warn/error/trace/time` (no external logging libs unless already present)
- Don't alter business logic—only add observability
- If ${target} is too broad (>10 files), **ask for narrower scope**

