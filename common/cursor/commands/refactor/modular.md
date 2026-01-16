# Command: Refactor for Modularity

## Goal

Transform ${target} into well-structured modules with clear responsibilities, boundaries, and dependency flow—each doing one thing well.

## Inputs

- Target: ${file|path_or_glob|component}
- Problem: ${monolith|mixed_concerns|tight_coupling} (what modularity issue to fix)
- Existing plan: ${plan_file_or_description} (optional—if absent, will create one)

## Steps

1. **Check for plan.** If ${existing_plan} exists, proceed to step 3. If not, continue to step 2.
2. **Analyze & plan structure:**

   - **Identify responsibilities** in ${target} (list distinct concerns/jobs)
   - **Map dependencies** (what depends on what? circular refs?)
   - **Define module boundaries** (how to split by concern, not by line count)
   - **Plan structure:**
     - New files/modules to create (name + single responsibility)
     - What moves where (group by concern)
     - Interfaces/contracts between modules
     - Dependency direction (enforce one-way flow)
   - **STOP. Present plan. Wait for "OK" before proceeding.**

3. **Execute refactor:**

   - Split ${target} by responsibility (e.g. Dashboard → Header/Sidebar/Content)
   - Create clear interfaces (props/exports/APIs)
   - Extract mixed concerns into separate modules (UI vs logic vs data)
   - Enforce single responsibility (each file <200 lines, one job)
   - Fix dependency direction (child → parent, not circular)
   - Encapsulate internals (limit exports to public API)

4. **Verify modularity.** Confirm:
   - Each module has one clear responsibility (pass "what does this do?" test)
   - Clean boundaries (no cross-cutting internal access)
   - Testable in isolation (mock dependencies easily)
   - No circular dependencies

## Output

- **Plan** (if created):
  - Responsibility map (current file → concerns identified)
  - Proposed structure (tree view of new modules)
  - Dependency graph (before/after)
- **Implementation**: unified diffs for all changes
- **Verification**:
  - Modules created (list with responsibility statements)
  - Dependency direction (before/after diagrams if needed)
  - Complexity reduction (files >200 lines before → after counts)

## Guardrails

- **If no plan exists, DO NOT refactor—analyze and plan first.**
- Split by responsibility, not by size (a 300-line file doing one thing may be fine).
- Do not break working code—preserve behavior, update tests.
- If creating >10 new files from one monolith, ask: "Is this the right granularity?"
