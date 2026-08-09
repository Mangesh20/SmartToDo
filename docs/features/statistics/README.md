# Statistics Feature

## Purpose
The Statistics feature calculates and displays task completion progress dashboard statistics dynamically calculated in memory.

---

## Scope
This feature owns:
*   Category-wise completion aggregation
*   Dynamic memory computations (total tasks vs. completed tasks per category)

This feature does **not** own:
*   Data persistence (it queries the task repository)
*   Direct database layouts

---

## Dependencies
The Statistics feature depends on:
*   Task Domain Layer (`TaskRepository` interface and `TaskCategory` enums)

---

## Specifications

| Specification | Purpose |
| --- | --- |
| `USE_CASE_SPEC.md` | Business rules for dynamic statistics calculation |
