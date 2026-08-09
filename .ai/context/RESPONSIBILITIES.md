# Repository Responsibilities

## Purpose

This document defines the responsibility of every top-level folder and document in the repository.

Before creating a new file, modifying an existing one, or generating code, determine where the information belongs using this document.

---

# Top Level Responsibilities

| Area | Responsibility |
|------|----------------|
| `lib/` | Production source code only. |
| `test/` | Verification of production code. |
| `docs/` | Product specifications, architecture and engineering decisions. |
| `.ai/` | AI operating model, workflows and engineering process. |

---

# docs/

The `docs/` folder contains project knowledge.

It answers questions such as:

- What are we building?
- Why are we building it?
- What are the business rules?
- What should the application do?

It must never contain:

- Source code
- AI prompts
- AI workflows
- AI skills

---

## Documents

| Document | Responsibility |
|----------|----------------|
| `ARCHITECTURE.md` | Overall application architecture and layer boundaries. |
| `DATABASE_SPEC.md` | Database contract and schema definition. |
| `FEATURE_ROADMAP.md` | Feature planning and implementation phases. |
| `DEVELOPMENT_RULES.md` | Coding standards and engineering conventions. |
| `docs/features/*` | Feature specifications and business rules. |

---

# .ai/

The `.ai` folder contains the AI operating model.

It answers questions such as:

- How should AI execute work?
- Which workflow should be followed?
- Which skill should be used?
- How should generated code be reviewed?

It must never become the source of truth for business requirements.

---

## Folder Responsibilities

| Folder | Responsibility |
|---------|----------------|
| `context/` | Stable project context required by AI. |
| `workflows/` | End-to-end engineering workflows. |
| `skills/` | Reusable engineering capabilities. |
| `templates/` | Templates for reusable documents. |
| `checklists/` | Completion and review checklists. |
| `contracts/` *(future)* | Rules governing AI behavior. |

---

# Source of Truth

Every concept has exactly one source of truth.

| Concept | Source of Truth |
|----------|-----------------|
| Architecture | `ARCHITECTURE.md` |
| Database Schema | `DATABASE_SPEC.md` |
| Feature Planning | `FEATURE_ROADMAP.md` |
| Development Rules | `DEVELOPMENT_RULES.md` |
| Business Rules | `docs/features/...` |
| AI Workflow | `.ai/workflows/` |
| AI Skills | `.ai/skills/` |

---

# Information Flow

Business Idea
    ↓
Feature Specification
    ↓
Architecture & Rules
    ↓
AI Workflow
    ↓
AI Skill
    ↓
Implementation
    ↓
Tests

Specifications drive implementation.

Implementation never becomes the source of truth.

---

# Repository Principles

1. Every document has a single responsibility.
2. Every business rule has exactly one source of truth.
3. Specifications are written before implementation whenever possible.
4. AI follows specifications; it never invents business rules.
5. Code implements specifications.
6. Tests verify specifications.