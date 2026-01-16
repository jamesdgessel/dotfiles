# Command: Comprehensive Analysis

## Goal

Perform deep analysis of ${target} to understand all components, dependencies, and interactions well enough to modify safely.

## Inputs

- Target: ${error|workflow|feature|component}
- Scope: ${path_or_glob} (optional—if blank, infer from context)
- Focus: ${specific_question} (optional)

## Steps

1. **Identify entry points.** Search for ${target} mentions; list all files involved (imports, definitions, references).
2. **Map responsibilities.** For each file, document:
   - Primary purpose (1 sentence)
   - Key exports/functions/classes
   - Dependencies (internal & external)
3. **Trace data flow.** Follow inputs → transformations → outputs. Note state management, side effects, API boundaries.
4. **Find constraints.** List: type contracts, validation rules, error handling, performance requirements, security checks.
5. **Surface risks.** Identify: tightly coupled code, missing tests, deprecated patterns, edge cases, concurrency issues.
6. **Verify completeness.** Cross-check: related tests, docs, recent changes (git history if needed), TODO/FIXME comments.

## Output

A structured Markdown report with:

- **Summary** (2-3 sentences of what ${target} does)
- **File inventory** (table: path | responsibility | criticality)
- **Flow diagram** (bulleted ASCII or description)
- **Dependencies** (internal + external packages)
- **Risks & gaps** (bulleted, prioritized)
- **Safe change zones** (where edits are low-risk vs high-risk)
- **Summary** (extremely concise summary for easy 10 second read for the user, include files + responsibilites)

## Guardrails

- If ${target} is ambiguous or spans >20 files, **ask for narrower scope** before proceeding.
- Do not propose changes—only analyze.
- If critical context is missing (env vars, configs, external services), **list what's unknown** before concluding.
