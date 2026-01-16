# Command: Break Down Files

## Goal

Split ${target} into smaller files through pure mechanical extraction—zero code changes, exact same behavior, only file boundaries change.

## Inputs

- Target: ${file_path}
- Threshold: ${line_count|default_500} (max lines per resulting file)
- Existing plan: ${plan_file_or_description} (optional—if absent, will create one)

## Steps

1. **Check for plan.** If ${existing_plan} exists, proceed to step 3. If not, continue to step 2.
2. **Analyze & plan breakdown:**

   - **Read ${target}** (identify natural boundaries: classes, functions, components, sections)
   - **Plan extraction** (table: what to extract | new filename | line count)
   - **Define new structure:**
     - What stays in original file (if anything)
     - What moves to new files (group by logical units)
     - Import/export strategy (how files reference each other)
   - **STOP. Present plan. Wait for "OK" before proceeding.**

3. **Execute mechanical split:**

   - Create new files with extracted code (copy verbatim, no edits)
   - Add necessary imports to each new file
   - Add exports from new files
   - Update original file to import from new files
   - **Change NOTHING else** (no renaming, no refactoring, no "while I'm here" fixes)

4. **Verify identical behavior.** Confirm:
   - All code preserved byte-for-byte (except imports/exports)
   - All original exports still available from original path (or re-exported)
   - Tests pass without modification
   - No functional changes whatsoever

## Output

- **Plan** (if created):
  - Current file analysis (sections identified, line counts)
  - Breakdown structure (table: new file | what moves | lines)
  - Import/export map (how new files connect)
- **Implementation**:
  - New files created (list with line counts)
  - Updated files (import changes only)
- **Verification checklist**:
  - ✓ Zero code logic changes
  - ✓ All exports preserved
  - ✓ Imports updated
  - ✓ Tests pass (no test changes needed)

## Guardrails

- **If no plan exists, DO NOT split—analyze and plan first.**
- **MECHANICAL ONLY:** No renaming, no refactoring, no improvements, no "quick fixes."
- If you see bugs/issues while splitting, **list them separately**—do not fix during breakdown.
- Preserve exact formatting, comments, whitespace (except where imports require changes).
- If splitting creates files that are still too large (>${threshold}), ask: "Split further or accept size?"
