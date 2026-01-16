# Spec-Out Command

**Purpose**: Create comprehensive `spec.md` files that serve as absolute source of truth for features/apps.

## Process

1. **Discovery Phase** - Ask questions systematically:
   - What is being built? (feature/app/system)
   - Who are the users/stakeholders?
   - What problem does it solve?
   - What are the success criteria?
   - What are the constraints (time, tech, budget)?

2. **Requirements Gathering** - Never assume, always ask:
   - Core functionality (every feature, every interaction)
   - User flows (step-by-step for each scenario)
   - Data models (entities, relationships, validation)
   - UI/UX requirements (layouts, interactions, responsive?)
   - Business rules (validations, permissions, workflows)
   - Technical requirements (stack, APIs, integrations)
   - Non-functional requirements (performance, security, scalability)

3. **Gap Analysis** - Before finalizing:
   - List any unclear/missing details
   - Ask specific questions for each gap
   - Wait for user confirmation on assumptions
   - Verify edge cases and error scenarios

4. **Spec Creation** - Only after full understanding:
   - Use template below
   - Be explicit and detailed
   - Include examples where helpful
   - Define all terminology
   - Document decisions and rationale

## Template Structure for spec.md

```markdown
# [Project/Feature Name]

## Overview

- Brief description
- Problem statement
- Goals and success metrics

## Users & Stakeholders

- Target users
- Roles and permissions

## Functional Requirements

### Feature 1: [Name]

**Description**: [What it does]
**User Flow**:

1. Step by step
2. ...

**UI/UX**:

- Layout description
- Interactions
- Validation rules

**Data Model**:

- Entities involved
- Fields and types
- Relationships

**Business Rules**:

- Validation logic
- Permissions
- Workflows

**Edge Cases**:

- Scenario 1
- Scenario 2

### [Repeat for each feature]

## Non-Functional Requirements

- Performance targets
- Security requirements
- Scalability needs
- Browser/device support

## Technical Specifications

- Tech stack
- Architecture patterns
- APIs/Integrations
- Database schema

## Out of Scope

- What is NOT included

## Open Questions

- [To be resolved]

## Decisions Log

- Decision: [What] | Rationale: [Why] | Date: [When]
```

## Rules

- **NEVER assume** - ask about every unclear detail
- **NEVER proceed** until user confirms understanding
- **ALWAYS ask** if multiple interpretations exist
- **ALWAYS verify** edge cases and error scenarios
- **ALWAYS be specific** - no vague descriptions
- Keep iterating questions until 100% clarity achieved

