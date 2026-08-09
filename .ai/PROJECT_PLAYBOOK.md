# PROJECT_PLAYBOOK

## Purpose

This document is the entry point for every AI working on this repository.

Before performing any implementation, modification, review or refactoring, read this document first.

The goal is to ensure every AI follows the same engineering process and produces deterministic output.

---

# Project Overview

Project Name:

**Smart Todo**

Project Type:

Offline-first Flutter application built using:

* Flutter
* Bloc
* Clean Architecture
* Drift (SQLite)
* GetIt
* Local Notifications

This repository follows **Specification Driven Development (SDD)**.

Specifications are the source of truth.

Implementation follows specifications.

---

# Engineering Philosophy

The repository follows these principles.

1. Specifications are written before implementation whenever possible.
2. Every business rule has a single source of truth.
3. AI must never invent business rules.
4. If requirements are ambiguous, ask questions instead of making assumptions.
5. Code implements specifications.
6. Tests verify specifications.

---

---

# Repository Structure

The responsibility of every directory and file in this repository is centralized in:
*   👉 **[RESPONSIBILITIES.md](/.ai/context/RESPONSIBILITIES.md)**

All file creations or edits must align with the definitions specified there.

---

# Read Order

Before starting any task, read documents in the following order.

## 1. Project Responsibilities

```
.ai/context/RESPONSIBILITIES.md
```

Understand where information belongs.

---

## 2. Project Architecture

```
docs/ARCHITECTURE.md
```

Understand application layers and dependencies.

---

## 3. Development Rules

```
docs/DEVELOPMENT_RULES.md
```

Follow project coding standards.

---

## 4. Feature Roadmap

```
docs/FEATURE_ROADMAP.md
```

Identify the current implementation phase.

---

## 5. Relevant Specifications

Read only the specifications related to the requested task.

Examples:

```
docs/DATABASE_SPEC.md

docs/features/task/domain.md

docs/features/dashboard/ui.md
```

---

# Development Workflow

Every feature follows the same lifecycle.

```
Idea

↓

Specification

↓

Review

↓

Approval

↓

Implementation

↓

Review

↓

Testing

↓

Completion
```

Implementation must never begin before understanding the specification.

---

# Working Rules

Before generating code:

* Read required specifications.
* Summarize the understood requirements.
* Identify missing information.
* List assumptions.
* Ask questions if assumptions affect correctness.

Only then begin implementation.

---

# Implementation Rules

Generate only what is requested.

Do not implement future phases.

Do not introduce additional architecture.

Do not add unnecessary dependencies.

Prefer consistency over creativity.

Follow existing project conventions.

---

# Review Rules

When reviewing code:

* Validate against specifications.
* Validate against architecture.
* Validate against development rules.
* Identify missing business rules.
* Identify assumptions.
* Suggest improvements separately from required fixes.

---

# Testing Rules

Tests verify specifications.

Tests must never introduce new business rules.

If a business rule is missing from specifications, request clarification instead of guessing.

---

# AI Skills

Engineering capabilities are defined inside:

```
.ai/skills/
```

Examples:

* Generate Domain
* Generate Repository
* Generate Bloc
* Generate Tests
* Review Code

Each skill performs one responsibility only.

---

# Workflows

Engineering workflows are defined inside:

```
.ai/workflows/
```

Examples:

* Feature Workflow
* Bug Fix Workflow
* Refactoring Workflow
* Review Workflow

Always follow the appropriate workflow before implementation.

---

# Templates

Reusable templates are located in:

```
.ai/templates/
```

Examples:

* Feature Specification
* ADR
* Test Plan

---

# Checklists

Completion criteria are defined in:

```
.ai/checklists/
```

A task is complete only after the relevant checklist passes.

---

# Definition of Done

A feature is considered complete when:

* Specification exists.
* Architecture is respected.
* Code compiles.
* Tests pass.
* Business rules are implemented.
* No undocumented assumptions remain.

---

# Guiding Principle

Specifications define the product.

Architecture defines the structure.

Workflows define the process.

Skills perform the work.

Code is the implementation.

Tests verify correctness.

Always optimize for correctness, maintainability and consistency over speed.

# Work Item Resolution

When executing a work item:

1. Read the work item.
2. Determine the feature.
3. Determine the implementation phase.
4. Select the appropriate workflow.
5. Select the appropriate skill.
6. Execute the implementation contract.