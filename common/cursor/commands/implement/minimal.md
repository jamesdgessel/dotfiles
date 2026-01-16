# Command: Minimal Implementation

## Goal
Apply surgical, minimal-risk fix for ${task} by changing only what's necessary—no scope creep, no refactoring, no distractions.

## Inputs
- Task: ${bug|feature|update}
- Target: ${path_or_glob}
- Existing plan: ${plan_file_or_description} (optional—if absent, will create one)

## Steps
1. **Check for plan.** If ${existing_plan} exists, verify it's current and proceed to step 3. If not, continue to step 2.
2. **Create minimal plan.**
   - Identify the **fewest files** needed to solve ${task}
   - List each file with: reason to touch | exact change (1 sentence) | risk level (low/med/high)
   - **STOP. Present plan. Wait for "OK" before proceeding.**
3. **Apply changes.**
   - Edit only the planned files
   - Use simplest approach that works (no clever abstractions, no bonus refactors)
   - Keep existing patterns/style—don't introduce new dependencies
4. **Verify minimal scope.** Confirm:
   - ${task} is solved
   - No unrelated changes introduced
   - Existing tests still pass (run if available)

## Output
- **Plan** (if created): table with file | change | risk
- **Implementation**: unified diffs for changed files only
- **Verification checklist**:
  - ✓ Solves ${task}
  - ✓ No scope creep
  - ✓ Tests pass (or manual verification steps)

## Guardrails
- **If no plan exists, DO NOT implement—create plan and stop.**
- Touch ≤5 files. If more needed, ask: "Can we narrow scope or is this actually comprehensive?"
- Do not refactor, reorganize, or "improve" code outside the fix.
- If tempted to add features/validations beyond ${task}, **ask first**.

