# Smart Todo - Development Rules

> This document defines coding conventions, folder structure, naming conventions, testing expectations, and implementation guidelines.
>
> All contributors (human or AI) must follow these rules.

---

# 1. General Principles

## Prefer Simplicity

Choose the simplest solution that satisfies the current requirement.

Do not introduce:

* Additional abstractions
* Extra layers
* Generic frameworks
* Complex patterns

unless they provide immediate value.

---

## Follow Existing Patterns

When implementing a new feature:

1. Check how similar features are implemented.
2. Follow the same structure.
3. Do not introduce competing patterns.

Consistency is more important than personal preference.

---

## Small Changes

Prefer small incremental commits.

Avoid implementing multiple unrelated features in a single change.

---

# 2. Architecture and Layout

All project directories, package boundaries, Clean Architecture layer dependencies, and inward-flow dependencies are defined in the central:
*   👉 **[ARCHITECTURE.md](/docs/architecture/ARCHITECTURE.md)**

All production code under `lib/` and tests under `test/` must strictly respect those architectural boundaries.

---

# 4. Naming Conventions

## Files

Use snake_case.

Examples:

```text
task.dart

task_repository.dart

create_task_use_case.dart

dashboard_bloc.dart
```

---

## Classes

Use PascalCase.

Examples:

```dart
Task

TaskRepository

CreateTaskUseCase

DashboardBloc
```

---

## Variables

Use camelCase.

Examples:

```dart
selectedDate

activeTasks

taskRepository
```

---

## Constants

Use camelCase.

Examples:

```dart
maxDailyOccurrences

defaultReminderMinutes
```

Avoid ALL_CAPS constants.

---

# 5. Feature Structure

Example:

```text
features/task/

├── data/
├── domain/
└── presentation/
```

---

## Domain

Contains:

```text
entities/
enums/
repositories/
use_cases/
```

Examples:

```text
task.dart

task_category.dart

task_repository.dart

create_task_use_case.dart
```

Domain must not import Flutter.

---

## Data

Contains:

```text
datasources/
models/
repositories/
```

Examples:

```text
task_dao.dart

task_model.dart

task_repository_impl.dart
```

Data layer may use:

* Drift
* SQLite
* External Packages

---

## Presentation

Contains:

```text
bloc/
pages/
widgets/
```

Examples:

```text
dashboard_bloc.dart

dashboard_page.dart

task_tile.dart
```

---

# 6. Bloc Rules

Every screen with state should use Bloc.

---

## Bloc Structure

*   **Separate Files**: States and Events must be defined in their own separate files (e.g., `feature_state.dart` and `feature_event.dart`).
*   **Sealed Classes**: State and Event base classes must be `sealed` classes, and subclasses should generally be `final`.
*   **Barrel File**: The Bloc file (e.g., `feature_bloc.dart`) must `export` the State and Event files so that UI files only need a single import.
*   **No Inline Classes**: Do not define State and Event classes inside the Bloc file.

---

## Event Naming

Use action-based naming.

Examples:

```dart
LoadTasks

CreateTask

UpdateTask

DeleteTask

CompleteTask
```

Avoid:

```dart
ButtonPressed

PageLoaded
```

---

## State Naming

Examples:

```dart
DashboardInitial

DashboardLoading

DashboardLoaded

DashboardError
```

State names should clearly describe UI state.

---

## Bloc Responsibilities

Bloc should:

* Receive Events
* Execute Use Cases
* Emit States

Bloc should NOT:

* Execute SQL
* Access Drift directly
* Contain large business rules

---

# 7. Repository Rules

Repositories are the only gateway to data.

---

Allowed:

```text
Bloc
↓
Use Case
↓
Repository
↓
Database
```

Forbidden:

```text
Bloc
↓
Database
```

---

## Repository Interfaces

Live in Domain.

Example:

```dart
abstract class TaskRepository
```

---

## Repository Implementations

Live in Data.

Example:

```dart
class TaskRepositoryImpl
```

---

# 8. Database Rules

Drift is the only database solution.

---

## Tables

Define tables inside:

```text
core/database/tables/
```

---

## Queries

Prefer DAO methods.

Avoid writing SQL directly in multiple places.

---

## Migrations

Whenever schema changes:

1. Increment schema version.
2. Add migration logic.
3. Verify existing data remains intact.

## Drift Conventions

- Register every table in `@DriftDatabase.tables`.
- Register every DAO in `@DriftDatabase.daos`.
- Prefer Drift's type-safe query builder over raw SQL queries.
- Use `views` only when the same complex query is reused frequently.
- Avoid `queries` unless a query is difficult or impossible to express with Drift's fluent API.

---

# 9. UI Rules

## Widgets

Keep widgets small.

Target:

```text
< 200 lines
```

If larger:

Extract widgets.

---

## Pages

Pages coordinate layout.

Pages should not contain large business logic.

---

## Reusable Widgets

Move reusable widgets into:

```text
shared/widgets/
```

Examples:

```text
primary_button.dart

app_text_field.dart

loading_indicator.dart
```

---

# 10. Navigation Rules

Use go_router exclusively.

Avoid:

```dart
Navigator.push(...)
```

throughout the codebase.

All navigation should be centralized.

---

# 11. Dependency Injection

Use get_it.

Dependencies must be registered in:

```text
app/di/
```

Example:

```dart
getIt.registerLazySingleton<TaskRepository>(
  () => TaskRepositoryImpl(),
);
```

Avoid manual dependency creation inside widgets.

Forbidden:

```dart
final repo = TaskRepositoryImpl();
```

inside UI code.

---

# 12. Error Handling

Never silently ignore exceptions.

Avoid:

```dart
try {
}
catch (_) {}
```

---

Convert exceptions into meaningful failures.

Examples:

```dart
DatabaseFailure

ValidationFailure

NotificationFailure
```

---

# 13. Logging

Use Logger package.

Avoid:

```dart
print()
```

in production code.

Allowed:

```dart
logger.d(...)
logger.e(...)
```

---

# 14. Testing Rules

Every new business feature should include tests.

---

## Domain Tests

Required:

* Use Cases
* Business Rules

---

## Repository Tests

Required:

* CRUD Operations
* Query Logic

---

## Bloc Tests

Required:

* Event -> State transitions

Use:

```text
bloc_test
mocktail
```

---

## Widget Tests

Add when:

* Complex interaction exists
* Business value exists

---

# 15. AI Development Rules

AI-generated code must:

1. Follow this document.
2. Follow ARCHITECTURE.md.
3. Avoid introducing new packages without justification.
4. Explain architectural changes before implementing them.

---

# 16. Pull Request Checklist

Before merging:

* Code compiles
* Tests pass
* No analyzer warnings
* No unused imports
* No debug prints
* Follows architecture rules
* Follows naming conventions

---

# 17. Golden Rule

When unsure:

1. Follow ARCHITECTURE.md
2. Choose the simpler solution
3. Prefer readability over cleverness
4. Optimize later, not now

````

The best place to store these would be:

```text
smart_todo/

├── ARCHITECTURE.md
├── docs/
│   └── DEVELOPMENT_RULES.md
└── lib/
````

After this, I'd actually add one more file:

```text
docs/FEATURE_ROADMAP.md
```

That would contain the exact implementation order (Database → Repository → UseCases → Dashboard → Create Task → Archive → Statistics → Notifications → AI), which is extremely useful when working with AI coding assistants because it prevents jumping around the codebase.
