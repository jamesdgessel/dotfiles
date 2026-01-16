# Command: Learn API/Framework

## Goal
Deeply understand ${subject} capabilities and identify specific, high-value integration opportunities for our codebase.

## Inputs
- Subject: ${url|docs|api_name|framework}
- Context: ${relevant_codebase_area} (optional—if blank, scan project to infer)
- Question: ${what_we_need} (optional—specific problem or capability we're exploring)

## Steps
1. **Extract core concepts.** Read docs/API reference; list: primary abstractions, key methods/endpoints, data models, authentication/config requirements.
2. **Map capabilities.** For each major feature, document:
   - What it does (1 sentence)
   - Input/output contracts
   - Constraints (rate limits, dependencies, platform requirements)
   - Common patterns/best practices from docs
3. **Infer our use case.** Quick scan of ${relevant_codebase_area} to identify:
   - Why we might need this (gap analysis)
   - Which existing code would benefit
   - Potential blockers (tech stack mismatch, complexity, cost)
4. **Document integration points.** List 3-5 specific, actionable ways to use ${subject} in our project—be concrete (file paths, function signatures, workflow steps).
5. **Surface gotchas.** Note: breaking changes in recent versions, migration complexity, performance considerations, security implications, vendor lock-in risks.

## Output
A structured Markdown report with:
- **What it is** (2-3 sentence overview)
- **Capabilities table** (feature | use case | API surface)
- **Our opportunity** (bulleted list: specific integration points with file paths)
- **Implementation sketch** (high-level steps, NOT actual code)
- **Risks & unknowns** (bulleted)
- **Quick verdict** (1-2 sentences: worth exploring? priority level?)

## Guardrails
- **Do not implement or write integration code**—only learn and document.
- If docs are unclear or you're inferring behavior, **flag assumptions explicitly**.
- If ${subject} requires account/API keys you don't have, **list what you can't verify** and continue with public docs.

