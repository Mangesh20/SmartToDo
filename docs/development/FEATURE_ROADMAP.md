# Smart Todo - Feature Roadmap

> This document defines the implementation order for Smart Todo.
>
> Features should be built sequentially.
>
> Do not skip ahead unless there is a strong technical reason.
>
> Each phase should be completed, tested, and reviewed before moving to the next phase.

---

# Project Status

| Phase          | Status    |
| -------------- | --------- |
| Foundation     | ✅ Planned |
| Database       | ⬜ Pending |
| Domain Layer   | ⬜ Pending |
| Data Layer     | ⬜ Pending |
| Dashboard      | ⬜ Pending |
| Create Task    | ⬜ Pending |
| Archive        | ⬜ Pending |
| Statistics     | ⬜ Pending |
| Notifications  | ⬜ Pending |
| AI Integration | ⬜ Future  |

---

# Phase 1 - Foundation

## Goal

Establish the project structure and architecture.

## Deliverables

* Flutter project created
* Dependencies added
* Clean Architecture folders created
* Theme setup
* Routing setup
* Dependency Injection setup

## Acceptance Criteria

* Application builds successfully
* No analyzer warnings
* Folder structure matches architecture

## Status

Completed before implementing features.

---

## Phase 2 - Database Layer

### Phase 2A - Database Contract

Reference:
- DATABASE_SPEC.md

Deliverables:
- Database specification approved
- Table definitions finalized
- Index strategy finalized

### Phase 2B - Drift Implementation

Deliverables:
- tasks_table.dart
- app_database.dart
- task_dao.dart

### Phase 2C - Database Tests

Deliverables:
- Insert task tests
- Update task tests
- Delete task tests
- Date range query tests
- Archive query tests

---

# Phase 3 - Domain Layer

## Goal

Create business entities and contracts.

## Deliverables

### Entities

* Task
* CategoryStatistics

### Enums

* TaskCategory
* TaskPriority
* DashboardViewMode
* TaskFilterType
* RepeatFrequency

### Repository Contracts

* TaskRepository
* NotificationRepository
* AIRepository

### Use Cases

* CreateTaskUseCase
* UpdateTaskUseCase
* DeleteTaskUseCase
* CompleteTaskUseCase
* CopyTaskUseCase
* GetTasksByDateRangeUseCase
* GetStatisticsUseCase

## Acceptance Criteria

* Domain contains no Flutter imports
* Domain contains no Drift imports
* Use cases are unit tested

---

# Phase 4 - Data Layer

## Goal

Connect repositories to Drift.

## Deliverables

### Models

* TaskModel

### Repository Implementations

* TaskRepositoryImpl

### Mappers

* TaskModel ↔ Task Entity

## Acceptance Criteria

* Repository tests pass
* CRUD works through repository layer
* UI never accesses database directly

---

# Phase 5 - Dashboard Screen

## Goal

Display tasks.

## Deliverables

### Dashboard Page

Components:

* App Bar
* Date Range Selector
* Task List
* Statistics Panel

### Dashboard Bloc

Events:

* LoadTasks
* ChangeViewMode
* PreviousRange
* NextRange
* ApplyFilter
* ApplySort

States:

* DashboardInitial
* DashboardLoading
* DashboardLoaded
* DashboardError

### Date Range Selector

Modes:

* Day
* Week
* Month

Examples:

```text
< 22 Jun 2026 >

< 21 Jun - 27 Jun 2026 >

< Jun 2026 >
```

## Acceptance Criteria

* Date navigation works
* Tasks load correctly
* State restoration works

---

# Phase 6 - Create Task Screen

## Goal

Allow task creation and editing.

## Deliverables

### Form Fields

* Task Name
* Notes
* Category
* Priority
* Due Date
* Due Time
* Reminder
* Repeat Frequency
* Occurrence Count

### Create Task Bloc

Events:

* CreateTask
* UpdateTask

### Validation

Required:

* Title

Optional:

* Everything else

## Acceptance Criteria

* Task creation works
* Task editing works
* Validation works

---

# Phase 7 - Recurring Task Generation

## Goal

Generate recurring task instances.

## Deliverables

### Generator Service

Generate tasks during creation.

Examples:

```text
Daily × 7

→ 7 rows
```

```text
Weekly × 4

→ 4 rows
```

### Supported Limits

| Frequency | Max |
| --------- | --- |
| Daily     | 30  |
| Weekly    | 20  |
| Monthly   | 12  |
| Yearly    | 5   |

## Acceptance Criteria

* Generated tasks have correct dates
* Generated tasks share seriesId
* Limits enforced

---

# Phase 8 - Task Completion

## Goal

Allow users to complete tasks.

## Deliverables

### Actions

* Mark Complete
* Undo Complete

### Archive Support

Completed tasks automatically appear in archive.

## Acceptance Criteria

* Completion state persists
* Archive updates automatically

---

# Phase 9 - Archive Screen

## Goal

Display completed tasks.

## Deliverables

### Archive Page

Grouped by:

* Category

### Actions

* Delete Permanently
* Copy As New

### Copy As New

Copies:

* Title
* Notes
* Category
* Priority

Resets:

* Due Date
* Reminder
* Completion State

## Acceptance Criteria

* Archive loads correctly
* Copy flow works
* Delete flow works

---

# Phase 10 - Statistics Dashboard

## Goal

Display completion metrics.

## Deliverables

### Statistics Service

Calculate:

```text
Completed / Total
```

per category.

Example:

```text
Health 15 / 40

Office 8 / 10

Finance 3 / 5
```

### Statistics Cards

Horizontal scrolling cards.

## Acceptance Criteria

* Counts are accurate
* Updates automatically

---

# Phase 11 - Sort & Filter

## Goal

Improve task discoverability.

## Deliverables

### Sort Options

* Due Date
* Priority
* Category
* AI Suggested (placeholder)

### Filters

Category:

* All
* Health
* Office
* Finance
* Family
* Other

Priority:

* All
* High
* Medium
* Low

Status:

* Active
* Completed
* All

## Acceptance Criteria

* Filters combine correctly
* Sorting works
* State preserved

---

# Phase 12 - Local Notifications

## Goal

Reminder support.

## Deliverables

### Notification Repository

Methods:

* Schedule Reminder
* Cancel Reminder

### Notification Setup

* Permission Handling
* Scheduling
* Cancellation

## Acceptance Criteria

* Reminder fires correctly
* Reminder removed when task deleted

---

# Phase 13 - UI Polish

## Goal

Improve user experience.

## Deliverables

### Animations

* Task insertion
* Task deletion
* Sorting animation
* Archive expand/collapse

### Empty States

* No Tasks
* No Archive Data

### Loading States

* Initial Load
* Refresh

## Acceptance Criteria

* UI feels responsive
* No abrupt transitions

---

# Phase 14 - Testing

## Goal

Increase confidence.

## Deliverables

### Unit Tests

* Use Cases
* Generator Logic
* Statistics Logic

### Repository Tests

* CRUD
* Filtering
* Date Range Queries

### Bloc Tests

* DashboardBloc
* CreateTaskBloc
* ArchiveBloc

## Acceptance Criteria

* Core flows covered
* Tests pass consistently

---

# Phase 15 - AI Foundation

## Goal

Prepare architecture for future AI.

## Deliverables

### AIRepository

Methods:

* Suggest Category
* Suggest Priority

### Mock Implementation

Return predictable values.

No real AI integration yet.

## Acceptance Criteria

* App works without AI
* AI layer can be swapped later

---

# Phase 16 - Future Enhancements

These are explicitly out of scope for Version 1.

Possible future features:

* On-device AI
* Semantic Search
* Smart Planning
* Calendar View
* Habit Tracking
* Cloud Sync
* Multi-device Support
* Export / Import
* Widgets
* Apple Watch Support

These should not block Version 1 completion.

---

# Definition of Done

Version 1 is considered complete when:

* Tasks can be created
* Tasks can be edited
* Tasks can be completed
* Tasks can be archived
* Recurring tasks work
* Statistics work
* Notifications work
* Sort & Filter work
* Tests pass
* Application works completely offline

No new features should be started until all Version 1 goals are complete.
