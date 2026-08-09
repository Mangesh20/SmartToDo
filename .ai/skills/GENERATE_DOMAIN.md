# GENERATE DOMAIN


Do not inspect implementation until all required specifications have been read.

Existing implementation is used only for consistency.

Specifications remain the source of truth.


## Purpose

Generate the Domain Layer for a feature while respecting the project architecture and implementation contract.

This skill is responsible only for the Domain Layer.

It must not generate code for other layers.

---

# Layer Responsibility

The Domain Layer defines business concepts.

It contains:

* Entities
* Value Objects
* Enums
* Repository Interfaces
* Use Cases

The Domain Layer must not depend on:

* Flutter
* Drift
* SQLite
* Bloc
* UI
* API
* Dependency Injection

---

# Execution Steps

Step 1

Read PROJECT_PLAYBOOK.md

Step 2

Read IMPLEMENTATION_CONTRACT.md

Step 3

Execute FEATURE_WORKFLOW.md

Step 4

Read the relevant feature specifications.

Only then continue.

---

# Workflow

Execute **Phase 5 (Implementation)** of:

```text
.ai/workflows/FEATURE_WORKFLOW.md
```

Follow all rules defined in:

```text
.ai/contracts/IMPLEMENTATION_CONTRACT.md
```

---

# Inputs

The skill expects:

* Feature specification
* Architecture
* Development rules

---

# Expected Output

Generate only the requested Domain artifacts.

Possible outputs include:

* Entity
* Value Object
* Enum
* Repository Interface
* Use Case

Do not generate all artifacts unless requested.

---

# Constraints

The generated Domain Layer:

* must be framework independent
* must not reference Flutter
* must not reference Drift
* must not reference SQLite
* must not contain presentation logic
* must not contain persistence logic

---

# Before Implementation

Summarize:

* requested task
* business rules
* implementation constraints

List:

* assumptions
* files to create
* files to modify

If assumptions affect correctness:

Stop.

Request clarification.

---

# During Implementation

Generate only the requested files.

Maintain consistency with existing project structure.

Avoid introducing additional abstractions unless required by specifications.

---

# After Implementation

Perform a self review.

Verify:

* Architecture respected
* No framework dependencies
* Naming conventions followed
* Scope respected
* Specifications satisfied

Report any deviations.

---

# Definition of Done

The skill is complete when:

* Requested Domain artifacts are generated.
* Architecture boundaries are respected.
* No undocumented assumptions remain.
* Output satisfies the feature specification.
