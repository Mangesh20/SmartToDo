# Smart Todo - Architecture Constitution

> This document is the single source of truth for architectural decisions.
>
> Any contributor (human or AI) must follow this document before adding or modifying code.
>
> If implementation and this document conflict, this document wins.

---

## 1. Project Vision

Smart Todo is an offline-first Flutter application built for learning and demonstrating:

* Flutter
* Bloc State Management
* Clean Architecture
* Drift (SQLite)
* Local Notifications
* Testable Architecture
* Future AI Integration

The application must remain simple, maintainable, and understandable.

Version 1 prioritizes simplicity over flexibility.

---

## 2. Core Principles

### Offline First
The application must function completely offline. All task data is stored locally. No backend is required. Internet connectivity must never be required for core functionality.

### Simplicity Over Premature Optimization
Avoid introducing complexity unless there is a proven requirement.
Examples:
* No task template table in V1
* No archive table in V1
* No statistics table in V1
* No cloud sync in V1

### Single Source Of Truth
The Drift database is the only source of truth. UI state must never duplicate task data unnecessarily.

### Feature First Architecture
Project structure:
```text
lib/
├── app/
├── core/
├── features/
└── shared/
```
Every feature folder (e.g., `lib/features/task/`, `lib/features/statistics/`) owns its own clean-architecture layers:
```text
presentation/
domain/
data/
```

### Business Logic Outside UI
Widgets should contain presentation logic only. Business logic belongs in Domain Entities, Use Cases, and Repositories. Never place business rules directly inside Widgets.

---

## 3. Technology Stack

| Layer                | Technology                  |
| -------------------- | --------------------------- |
| UI                   | Flutter Material 3          |
| State Management     | flutter_bloc                |
| Navigation           | go_router                   |
| Database             | Drift                       |
| Local Storage        | SQLite                      |
| Dependency Injection | get_it                      |
| Notifications        | flutter_local_notifications |
| Testing              | bloc_test, mocktail         |

---

## 4. Clean Architecture Rules

Application flow:
```text
UI ──> Bloc ──> Use Case ──> Repository ──> Database (Drift)
```

Allowed dependencies:
```text
Presentation ──> Domain <── Data
```
*Note: The Domain layer is completely independent and must never depend on Flutter, Bloc, Drift, SQLite, or UI frameworks.*

---

## 5. Database Architecture

To maintain a single source of truth and avoid desynchronization, the database tables, indices, and schema definitions are detailed in:
*   👉 **[DATABASE_SPEC.md](/docs/specifications/DATABASE_SPEC.md)**

---

## 6. Recurring Tasks Strategy

Recurring tasks are generated immediately as individual records in the database during task creation. The system does not generate tasks dynamically.
The business validation rules, naming conventions, and frequency limits are specified under:
*   👉 **[DOMAIN_SPEC.md](/docs/features/tasks/DOMAIN_SPEC.md)**
*   👉 **[USE_CASE_SPEC.md](/docs/features/tasks/USE_CASE_SPEC.md)**

---

## 7. Presentation & UI Specifications

The screen layouts (Dashboard, App Bar, Segmented Controls), sorting & filtering options, archive views, and task form field descriptions are located under:
*   👉 **[UI_SPEC.md](/docs/features/tasks/UI_SPEC.md)**

---

## 8. AI Strategy

AI is optional. The application must function without AI.

### Future AI Features
Potential uses include:
* Category Suggestion
* Priority Suggestion
* Smart Planning
* Smart Search
* Task Summaries

### Architecture Rule
AI must always be hidden behind an abstraction (e.g., `AIRepository`). UI and Bloc must never know which AI implementation is being used.

---

## 9. Testing Strategy

Minimum required tests:
* Use Cases (Domain business logic)
* Repositories (Data mapping and transaction logic)
* Blocs (State transition logic)

Widget tests should be added for business-critical screens.

---

## 10. Version 1 Completion Criteria

Version 1 is complete when the application supports:
* Create Task
* Edit Task
* Delete Task
* Complete Task
* Recurring Task Generation
* Archive View
* Statistics Dashboard
* Sort & Filter
* Date Range Navigation
* Local Notifications
* Offline Operation

No major features should be added until these goals are achieved.

---

## 11. Architectural Decision Rule

Before introducing new tables, packages, architectural layers, or abstractions, ask:
> Does this simplify Version 1?

If the answer is no, do not add it.
