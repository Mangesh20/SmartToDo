# FEATURE WORKFLOW

## Purpose

This workflow defines the standard lifecycle for implementing every new feature in this repository.

All feature implementations must follow this workflow.

---

# Workflow Overview

```text
Feature Request
        │
        ▼
Requirement Analysis
        │
        ▼
Specification
        │
        ▼
Specification Review
        │
        ▼
Implementation Planning
        │
        ▼
Implementation
        │
        ▼
Code Review
        │
        ▼
Testing
        │
        ▼
Feature Complete
```

---

# Phase 1 — Requirement Analysis

Objective

Understand the requested feature.

Actions

* Read the feature request.
* Identify affected modules.
* Identify the implementation phase from FEATURE_ROADMAP.md.
* Identify missing information.

Output

* Feature summary
* Questions (if any)

---

# Phase 2 — Specification

Objective

Locate all specifications required for implementation.

Actions

Read:

* PROJECT_PLAYBOOK
* RESPONSIBILITIES
* ARCHITECTURE
* DEVELOPMENT_RULES
* Relevant feature specifications

Output

* List of applicable specifications
* List of implementation constraints

Implementation must not begin until specifications are understood.

---

# Phase 3 — Specification Review

Objective

Validate implementation readiness.

Actions

Summarize:

* Functional requirements
* Business rules
* Technical constraints

List:

* Assumptions
* Unknowns

If assumptions affect correctness:

Stop.

Request clarification.

---

# Phase 4 — Implementation Planning

Objective

Create an implementation plan.

Actions

List:

Files to create

Files to modify

Files to remove (if any)

Identify:

* Layer
* Dependencies
* Tests required

Output

Implementation plan.

---

# Phase 5 — Implementation

Objective

Generate production code.

Rules

* Follow IMPLEMENTATION_CONTRACT.md.
* Follow project architecture.
* Keep changes minimal.
* Do not implement future roadmap items.
* Maintain consistency.

Output

Production-ready implementation.

---

# Phase 6 — Code Review

Objective

Review generated implementation.

Validate

* Architecture
* Specifications
* Naming
* Scope
* Simplicity

Output

Review summary.

---

# Phase 7 — Testing

Objective

Verify implementation.

Generate or update tests when required.

Tests must verify documented behavior only.

Do not invent new requirements.

---

# Phase 8 — Completion

A feature is complete when:

* Specifications are satisfied.
* Code compiles.
* Tests pass.
* No undocumented assumptions remain.
* Scope matches the request.

---

# Workflow Rules

Never skip a phase.

If a phase cannot be completed because information is missing:

Stop.

Request clarification.

Do not continue with assumptions.

---

# Expected Deliverables

Every completed feature should produce:

* Updated implementation
* Updated tests (when applicable)
* Updated specifications (if explicitly requested)
* Summary of completed work
* Remaining work (if any)
