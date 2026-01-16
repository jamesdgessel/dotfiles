# Command: Refactor for Reusability

## Goal

Transform ${target} into modular, reusable components by eliminating duplication, breaking monoliths, and extracting composable units.

## Inputs

- Target: ${file|path_or_glob|monolith}
- Focus: ${duplication|monolith|hard_coded} (what reusability problem to solve)
- Existing plan: ${plan_file_or_description} (optional—if absent, will create one)

## Steps

1. **Check for plan.** If ${existing_plan} exists, proceed to step 3. If not, continue to step 2.
2. **Research & plan across 3 domains:**

   **A. Our codebase**

   - Find duplicate/similar code patterns in ${target} and beyond
   - Identify monolithic functions (>50 lines, multiple responsibilities)
   - List hard-coded values that should be parameters/config

   **B. Our installed packages**

   - Check if existing dependencies solve what ${target} does
   - Find internal shared libraries we should use

   **C. External packages/services**

   - Research if popular packages/frameworks provide this (avoid NIH)
   - Consider if SaaS/API better than maintaining code

   **Create refactor plan:**

   - Files to extract/merge (with new structure)
   - Shared utilities to create
   - Parameters to expose for reusability
   - Where to move code (create new shared/ dir? use existing utils/?)
   - Dependencies to add/remove
   - **STOP. Present plan. Wait for "OK" before proceeding.**

3. **Execute refactor.**

   - Extract pure functions/components from monoliths
   - Merge duplicated code into single reusable implementation
   - Parameterize hard-coded values (props/args/config)
   - Create clear interfaces/contracts
   - Update all call sites to use new shared code
   - Remove dead code after consolidation

4. **Verify reusability.** Confirm:
   - No duplication remains (search for similar patterns)
   - New components are generic (not tied to one use case)
   - Clear documentation/types for reuse by others
   - All original functionality preserved

## Output

- **Plan** (if created):
  - Duplication report (code blocks + locations)
  - Proposed structure (new files + what moves where)
  - Reusability matrix (what becomes reusable + who can use it)
- **Implementation**: unified diffs for all changes
- **Verification**:
  - Duplication eliminated (before/after counts)
  - New reusable units created (list with signatures)
  - Call sites updated (count)
  - Bundle size impact (if measurable)

## Guardrails

- **If no plan exists, DO NOT refactor—research and plan first.**
- Do not break existing functionality—all call sites must work unchanged (or be updated together).
- If monolith is >500 lines, ask: "Phase this refactor or do it all at once?"
- Flag if creating new abstractions that only have 1 user (might be premature).
