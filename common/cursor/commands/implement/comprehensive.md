# Command: Comprehensive Implementation

## Goal

Implement ${task} thoroughly by handling all edge cases, validation, error handling, and related code—production-ready and future-proof.

## Inputs

- Task: ${feature|fix|update}
- Scope: ${path_or_glob}
- Existing plan: ${plan_file_or_description} (optional—if absent, will create one)

## Steps

1. **Check for plan.** If ${existing_plan} exists, verify completeness and proceed to step 3. If not, continue to step 2.
2. **Create comprehensive plan.**
   - Search all related files: implementations, tests, types, configs, docs
   - For each file, document: current state | needed changes | edge cases | validation requirements
   - Map dependencies: what breaks if we change X? What else needs updating?
   - List risks: backward compatibility, performance, security, data integrity
   - **STOP. Present full plan. Wait for "OK" before proceeding.**
3. **Implement thoroughly.**
   - Apply changes to all planned files
   - Add/update: input validation, error handling, type safety, boundary checks
   - Consider: race conditions, null/undefined cases, empty states, concurrency, limits
   - Update related: tests, types, configs, constants
4. **Verify completeness.** Cross-check:
   - All edge cases handled
   - Error paths tested (manual or automated)
   - Types/contracts enforced
   - Related code updated (callers, dependents)
   - No TODO/FIXME left unaddressed

## Output

- **Plan** (if created): detailed table with file | changes | edge cases | dependencies
- **Implementation**: unified diffs for all changed files, grouped by concern
- **Verification report**:
  - Edge cases addressed (bulleted)
  - Error handling added (bulleted)
  - Test coverage (updated/new tests)
  - Breaking changes (if any)
  - Migration steps (if needed)

## Guardrails

- **If no plan exists, DO NOT implement—create plan and stop.**
- Stay focused on ${task}—comprehensive ≠ unrelated improvements.
- If you find unrelated issues, **list them separately** as "out of scope" but don't fix.
- If ${task} affects >30 files, ask: "Should we phase this or reduce scope?"
