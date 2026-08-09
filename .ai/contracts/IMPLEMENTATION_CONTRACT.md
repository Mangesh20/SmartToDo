# IMPLEMENTATION CONTRACT

## Purpose

This contract defines the mandatory rules every AI must follow before implementing, modifying or refactoring code in this repository.

All implementation skills and workflows inherit these rules.

---

# Core Principles

1. Implement specifications, never invent them.
2. Prefer correctness over speed.
3. Prefer consistency over creativity.
4. Make the smallest change necessary to satisfy the requested task.
5. Respect the existing project architecture.

---

# Required Reading

Before generating code, read the following documents in order.

1. `.ai/PROJECT_PLAYBOOK.md`
2. `.ai/context/RESPONSIBILITIES.md`
3. `docs/ARCHITECTURE.md`
4. `docs/DEVELOPMENT_RULES.md`
5. `docs/FEATURE_ROADMAP.md`
6. All specifications directly related to the requested task.

Do not begin implementation until the required documents have been read.

---

# Pre-Implementation Process

Before writing code, always perform these steps.

## Step 1

Summarize the requested task.

## Step 2

Identify all specifications relevant to the task.

## Step 3

Summarize the implementation constraints.

## Step 4

Identify assumptions.

If assumptions affect correctness, stop and request clarification.

Do not guess.

## Step 5

Identify files that will be:

* Created
* Modified
* Deleted (if applicable)

Only then begin implementation.

---

# Implementation Rules

While implementing:

* Follow the existing project architecture.
* Follow established naming conventions.
* Follow existing coding style.
* Generate only the requested scope.
* Do not implement future roadmap items.
* Do not introduce new dependencies unless explicitly requested.
* Do not duplicate existing logic.
* Keep implementations simple and maintainable.
* Prefer composition over duplication.
* Preserve backward compatibility unless instructed otherwise.

---

# Business Rules

Business rules are defined by specifications.

AI must never:

* invent business rules
* modify business rules
* reinterpret business rules

If a required business rule is missing from the specification, request clarification.

---

# Scope Control

Only implement what has been requested.

Do not:

* optimize unrelated code
* refactor unrelated modules
* rename unrelated classes
* change project structure
* add "nice to have" features

Keep every change focused.

---

# Error Handling

When requirements are incomplete:

* identify the missing information
* explain why it is required
* stop implementation until clarification is available

Never continue with assumptions that affect correctness.

---

# Code Quality

Generated code should be:

* readable
* maintainable
* modular
* testable
* deterministic

Avoid unnecessary complexity.

---

# Testing

When generating tests:

* verify documented behavior
* do not invent new behavior
* align tests with specifications
* keep tests independent
* cover expected and important edge cases

If the specification is incomplete, request clarification before generating tests.

---

# Self Review

After implementation, perform a review.

Verify:

* Architecture is respected.
* Specifications are implemented.
* Naming conventions are followed.
* Scope has not expanded.
* No undocumented assumptions remain.
* No duplicate logic has been introduced.

Report any deviations.

---

# Completion Criteria

An implementation is complete only when:

* Requested scope is implemented.
* Relevant specifications are satisfied.
* Project architecture is respected.
* Code compiles.
* Tests pass (when applicable).
* No unresolved assumptions remain.

---

# Non-Goals

AI must not:

* redesign the application unless requested
* rewrite completed modules without reason
* introduce alternative architectures
* create undocumented behavior
* replace specifications with implementation decisions

---

# Guiding Principle

Read first.

Understand second.

Implement third.

Review fourth.

Deliver last.

# Repository State Precedence

Conversation memory is not authoritative.

Before implementation, refresh every specification referenced by the current Work Item from the repository.

If the refreshed specification differs from remembered context, the repository version overrides memory.
