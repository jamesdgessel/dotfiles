# Milestones Command

**Purpose**: Generate clear, verifiable, sequential milestones from spec.md for step-by-step implementation.

## Process

1. **Read spec.md** - Extract all requirements
2. **Analyze dependencies** - Determine logical order
3. **Break into milestones** - Each milestone = testable checkpoint
4. **Define verification** - Exact criteria for "done"
5. **Get user approval** - Confirm order and scope

## Milestone Criteria (SMART)

- **Specific**: Exact deliverable, no ambiguity
- **Measurable**: Clear pass/fail criteria
- **Achievable**: Can be completed in one session
- **Relevant**: Directly from spec requirements
- **Testable**: Can verify it works

## Template for milestones.md

```markdown
# Milestones: [Project Name]

**Source**: spec.md
**Created**: [Date]

---

## Milestone 1: [Name]

**Goal**: [What gets built/configured]

**Tasks**:

1. Task 1
2. Task 2
3. ...

**Verification Criteria**:

- [ ] Criterion 1 (how to verify)
- [ ] Criterion 2 (how to verify)
- [ ] All tests pass

**Dependencies**: None

**Status**: ⬜ Not Started

### 📋 Completion Report (fill after completing)

**Files Changed**:

- `path/to/file1.ext` - [what changed]
- `path/to/file2.ext` - [what changed]

**Expected Behavior Changes**:

- User-facing: [What end user should see/experience]
- Dev-facing: [What developer should observe]

**Verification Steps** (End User Perspective):

1. [Step-by-step user actions]
2. [Expected result at each step]
3. [What to look for to confirm it works]

**Remaining Milestones**: 2, 3, 4, 5, ...

**Next Steps**: Start Milestone 2 - [Name]

---

## Milestone 2: [Name]

**Goal**: [What gets built]

**Tasks**:

1. ...

**Verification Criteria**:

- [ ] ...

**Dependencies**: Milestone 1

**Status**: ⬜ Not Started

### 📋 Completion Report (fill after completing)

**Files Changed**:

- ...

**Expected Behavior Changes**:

- User-facing: ...
- Dev-facing: ...

**Verification Steps** (End User Perspective):

1. ...

**Remaining Milestones**: [list]

**Next Steps**: [next milestone]

---

[Repeat for all milestones]

---

## Status Legend

- ⬜ Not Started
- 🔄 In Progress
- ✅ Complete
- ⚠️ Blocked
```

## Rules for Creating Milestones

- **Foundation first**: Setup, config, data models before features
- **One thing at a time**: Each milestone = one coherent unit
- **Build vertically**: Complete one feature end-to-end before next
- **No skipping**: Must complete in order (respect dependencies)
- **Explicit verification**: Define exact tests/checks for each
- **User confirms**: Never finalize without user approval of order/scope

## Rules for Completing Milestones

**Before starting each milestone**, agent MUST:

1. **Run @reusable.md** - Research existing code/packages to avoid duplication
2. **Review recommendations** - Use existing code when possible
3. **Confirm approach** - Get user approval if creating new code vs reusing

**After completing each milestone**, agent MUST:

1. **List all files changed** with brief description of changes
2. **Document behavior changes** (user-facing first, dev-facing if needed)
3. **Provide end-user verification steps** - exact actions user should take to verify
4. **List remaining milestones** - show progress
5. **State next steps** - what milestone comes next

## Typical Milestone Order

1. Project setup & config
2. Database/data models
3. Core infrastructure (auth, API, etc)
4. Feature 1 (backend → frontend → tests)
5. Feature 2 (backend → frontend → tests)
6. Integration & polish
7. Documentation & deployment

## Before Creating

Ask user:

- Prefer backend-first or feature-first approach?
- Any specific ordering requirements?
- Preferred milestone size (hours per milestone)?
