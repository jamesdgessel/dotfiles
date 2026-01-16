# Command: Organize Codebase

## Goal

Restructure ${target} file/folder organization for maximum clarity, discoverability, and logical grouping—make it obvious where everything lives.

## Inputs

- Target: ${path_or_glob|entire_project}
- Problem: ${misplaced_files|flat_structure|unclear_grouping} (what org issue to fix)
- Existing plan: ${plan_file_or_description} (optional—if absent, will create one)

## Steps

1. **Check for plan.** If ${existing_plan} exists, proceed to step 3. If not, continue to step 2.
2. **Audit & plan organization:**

   - **Analyze current structure** (list directories + what they contain)
   - **Identify issues:**
     - Misplaced files (utils in components/, business logic in UI, etc.)
     - Inconsistent patterns (some by feature, some by type)
     - Flat/shallow structure (too many files in one dir)
     - Deep nesting (>4 levels, hard to navigate)
     - Unclear naming (vague folder names, mixed concerns)
   - **Propose structure:**
     - Organization pattern (feature-based? layer-based? hybrid?)
     - Directory hierarchy (with purpose statements)
     - File moves (from → to, with reason)
     - New conventions (naming, grouping rules)
   - **STOP. Present plan. Wait for "OK" before proceeding.**

3. **Execute reorganization:**

   - Create new directory structure
   - Move files to logical homes (group by feature/domain/layer)
   - Update all imports/references
   - Apply consistent naming conventions
   - Add index files for clean exports (if appropriate)
   - Update configs (tsconfig paths, aliases, etc.)

4. **Verify organization.** Confirm:
   - Clear mental model (can find any file in <10 seconds)
   - Consistent patterns throughout
   - Related files are co-located
   - Separation of concerns at folder level
   - All imports updated, no broken references

## Output

- **Plan** (if created):
  - Current structure audit (tree view + issues)
  - Proposed structure (tree view + rationale)
  - Move list (table: file | from | to | reason)
  - New conventions (rules for future placement)
- **Implementation**:
  - File moves executed (summary count)
  - Import updates (count)
  - New directories created
- **Verification**:
  - Before/after structure comparison
  - Navigation test (can you find X? Y? Z?)
  - All references resolved

## Guardrails

- **If no plan exists, DO NOT move files—audit and plan first.**
- Do not break working code—update all imports atomically.
- If moving >50 files, ask: "Phase this reorganization?"
- Preserve git history where possible (use git mv if available).
- If changing core shared paths, warn about impact on team (merge conflicts).
