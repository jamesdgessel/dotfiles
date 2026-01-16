# Review Spec Command

**Purpose**: Comprehensive review of spec.md, milestones.md, and implementation to identify gaps, concerns, and recommendations.

## Process

1. **Read all artifacts**:
   - spec.md - original requirements
   - milestones.md - planned/completed milestones
   - Implementation files - actual code

2. **Analyze alignment**:
   - Does implementation match spec?
   - Were all milestones completed?
   - Any spec requirements missing?

3. **Identify issues**:
   - Gaps between spec and implementation
   - Incomplete milestones
   - Untested features
   - Technical debt introduced
   - Security/performance concerns

4. **Generate recommendations**:
   - What needs fixing
   - What needs testing
   - What needs documentation
   - Future improvements

## Review Template

```markdown
# Spec Review Report

**Date**: [Date]
**Reviewer**: AI Agent
**Project**: [Name from spec.md]

---

## 1. Spec Coverage Analysis

### ✅ Implemented Requirements

- [ ] Requirement 1 from spec - [status: complete/partial/missing]
- [ ] Requirement 2 from spec - [status]
- ...

### ❌ Missing/Incomplete Requirements

- Requirement X - [what's missing and why]
- ...

### 📊 Coverage Summary

- Total requirements: X
- Fully implemented: Y
- Partially implemented: Z
- Not implemented: W
- **Coverage: XX%**

---

## 2. Milestone Completion Review

### Milestone Status

- Milestone 1: ✅ Complete - [verified/unverified]
- Milestone 2: ⚠️ Incomplete - [what's missing]
- Milestone 3: ⬜ Not started
- ...

### Milestone Issues

- [Any milestones marked complete but not properly verified]
- [Any dependencies that were skipped]
- [Any verification criteria not met]

---

## 3. Implementation Quality

### Code Structure

- ✅ Good: [what was done well]
- ⚠️ Concerns: [what needs attention]
- ❌ Issues: [what needs fixing]

### Technical Debt

- [List any shortcuts taken]
- [List any TODOs/FIXMEs in code]
- [List any hardcoded values that should be config]

### Testing Coverage

- Unit tests: [Y/N, coverage %]
- Integration tests: [Y/N]
- E2E tests: [Y/N]
- Manual verification: [completed/incomplete]

### Security Review

- [Authentication/authorization properly implemented?]
- [Input validation present?]
- [Sensitive data properly handled?]
- [Known vulnerabilities?]

### Performance Review

- [Any obvious bottlenecks?]
- [Database queries optimized?]
- [Caching strategy implemented?]
- [Bundle size concerns?]

---

## 4. Gaps & Concerns

### Critical Gaps (Must Fix)

1. [Gap description] - **Impact**: [user/system impact]
2. ...

### Non-Critical Gaps (Should Fix)

1. [Gap description] - **Impact**: [minor impact]
2. ...

### Concerns (Monitor)

1. [Concern description] - **Risk**: [potential issue]
2. ...

---

## 5. Recommendations

### Immediate Actions (Do Now)

1. [Action] - **Why**: [reason] - **Effort**: [small/medium/large]
2. ...

### Short-term Improvements (Next Sprint)

1. [Improvement] - **Why**: [reason] - **Effort**: [estimate]
2. ...

### Long-term Enhancements (Future)

1. [Enhancement] - **Why**: [reason] - **Effort**: [estimate]
2. ...

---

## 6. Alignment Summary

### Spec → Milestones Alignment

- ✅ All spec requirements mapped to milestones: [Y/N]
- ⚠️ Issues: [any spec items not in milestones]

### Milestones → Implementation Alignment

- ✅ All completed milestones properly implemented: [Y/N]
- ⚠️ Issues: [any milestones marked complete but not implemented]

### Overall Project Health

- **Status**: [On Track / Needs Attention / Critical Issues]
- **Completeness**: [XX%]
- **Quality**: [High / Medium / Low]
- **Ready for**: [Dev / Testing / Staging / Production / Not Ready]

---

## 7. Sign-Off Checklist

Before marking project complete, verify:

- [ ] All spec requirements implemented or documented as out-of-scope
- [ ] All milestones marked complete and verified
- [ ] All verification steps from milestones passed
- [ ] No critical gaps or security issues
- [ ] Documentation up to date
- [ ] Tests passing (if applicable)
- [ ] Performance acceptable
- [ ] Ready for user acceptance testing

---

## Next Steps

1. [First action to take]
2. [Second action to take]
3. ...

**Estimated effort to address all issues**: [hours/days]
```

## Review Rules

- **Be thorough** - Check every requirement, every milestone
- **Be objective** - Document both good and bad
- **Be specific** - Don't say "needs improvement", say what specifically
- **Be actionable** - Every issue should have a recommended fix
- **Be honest** - If implementation doesn't match spec, say so
- **Prioritize** - Separate critical from nice-to-have
- **Verify claims** - Check milestone completion reports against actual code
- **Think end-user** - Will the user get what they expected from spec?

## When to Run

- After all milestones marked complete (before final sign-off)
- When user requests review
- Before moving to production
- When significant concerns arise during implementation
