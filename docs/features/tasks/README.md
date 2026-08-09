# Task Feature

## Purpose

The Task feature is the core business feature of the Smart Todo application.

Every todo item created by the user is represented as a Task.

This feature is responsible for defining:

* the business model
* business rules
* task lifecycle
* recurrence behaviour
* completion behaviour

It is the foundation upon which Dashboard, Archive, Notifications and AI Suggestions are built.

---

# Scope

This feature owns:

* Task Domain
* Task Persistence
* Task Creation
* Task Editing
* Task Completion
* Task Recurrence

This feature does **not** own:

* Dashboard presentation
* Archive presentation
* Local notifications
* AI categorization
* AI prioritization

Those features consume the Task feature.

---

# Dependencies

Task has no business feature dependencies.

It is the foundational feature of the application.

---

# Consumers

The following features consume Task:

* Dashboard
* Archive
* Notifications
* AI Suggestions
* Statistics

---

# Specifications

This feature is defined by the following specifications.

| Specification                    | Purpose                         |
| -------------------------------- | ------------------------------- |
| `DOMAIN_SPEC.md`                 | Business model and domain rules |
| `PERSISTENCE_SPEC.md` *(future)* | Storage requirements            |
| `UI_SPEC.md` *(future)*          | User interface                  |
| `TEST_SPEC.md` *(future)*        | Feature verification            |

---

---

# Implementation Order

The sequential build sequence, deliverables, status, and completion criteria for the Task feature phases (including Enums, Entities, Repository, and Use Cases) are tracked in the central:
*   👉 **[FEATURE_ROADMAP.md](/docs/development/FEATURE_ROADMAP.md)**

