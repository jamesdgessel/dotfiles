# Command: Research Reusable Components

## Goal

Comprehensively identify existing reusable code across codebase and packages to prevent duplication and maximize code reuse for ${task}.

## Inputs

- Task: ${feature|component|function} we need to build
- Scope: ${path_or_glob} (where we're thinking of adding new code)
- Requirements: ${specific_needs} (what functionality we need)

## Steps

1. **Search our codebase.** Find existing:
   - Components/functions with similar behavior
   - Utilities/helpers that overlap with ${requirements}
   - Base classes/interfaces we can extend
   - Patterns already established (don't reinvent)
2. **Scan installed packages.** Check package.json + imports:
   - Which dependencies already provide ${requirements}?
   - Underutilized packages we're already paying bundle cost for
   - Internal shared libraries/monorepo packages
3. **Research external options.** Identify:
   - Popular packages for ${task} (npm/pypi/etc)
   - Framework built-ins we're not using
   - SaaS/API services that solve this (vs building)
   - Open-source libraries with good maintenance
4. **Analyze gaps.** For each candidate, document:
   - What it provides vs what we need (coverage %)
   - Integration effort (trivial/moderate/complex)
   - Bundle/performance cost
   - Maintenance burden (DIY vs dependency)
5. **Recommend approach.** Rank options:
   - **Reuse existing:** specific file/function to use + any adapters needed
   - **Extend existing:** what to inherit/compose from
   - **Add dependency:** package name + justification
   - **Build new (last resort):** why nothing existing works

## Output

A structured Markdown report with:

- **What we need** (1-2 sentences)
- **Existing code inventory** (table: path | what it does | reusability score | gap)
- **Package analysis** (installed: name | relevant features | coverage %)
- **External options** (package/service | pros | cons | recommendation)
- **Decision matrix** (ranked: approach | effort | maintainability | best fit?)
- **Final recommendation** (1-2 sentences: what to use and why)

## Guardrails

- **Do not implement**—only research and recommend.
- If multiple good options exist, **present top 3 with tradeoffs** instead of picking.
- Flag if we're about to duplicate code that exists <10 files away.
- If external package is >50KB and we need <10% of features, suggest alternatives.
