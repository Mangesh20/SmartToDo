# Smart Todo - Database Specification

> This document defines the database schema, constraints, indexing strategy, query expectations, and migration guidelines for Smart Todo.
>
> This document is the authoritative source for all database-related decisions.
>
> If implementation and this document conflict, this document wins.

---

# 1. Database Goals

The database must support:

* Offline-first operation
* Fast task retrieval
* Fast dashboard queries
* Recurring task generation
* Archive support
* Statistics calculations
* Future AI enhancements

The database design should remain intentionally simple for Version 1.

---

# 2. Database Technology

Database Engine:

```text
SQLite
```

Database Framework:

```text
Drift
```

Storage:

```text
Local Device Storage
```

No remote database is used in Version 1.

---

# 3. Schema Version

Current Version:

```text
1
```

Version 1 contains a single table.

```text
tasks
```

No additional tables should be introduced without updating:

* ARCHITECTURE.md
* DATABASE_SPEC.md

---

# 4. Tasks Table

## Table Name

```text
tasks
```

---

## Schema

| Column      | Type     | Nullable | Notes                   |
| ----------- | -------- | -------- | ----------------------- |
| id          | INTEGER  | No       | Primary Key             |
| seriesId    | INTEGER  | Yes      | Recurring task grouping |
| title       | TEXT     | No       | Task title              |
| notes       | TEXT     | Yes      | Task description        |
| category    | INTEGER  | No       | Enum value              |
| priority    | INTEGER  | No       | Enum value              |
| createdAt   | DATETIME | No       | Creation timestamp      |
| updatedAt   | DATETIME | No       | Last update timestamp   |
| dueAt       | DATETIME | Yes      | Due date/time           |
| reminderAt  | DATETIME | Yes      | Reminder date/time      |
| isCompleted | BOOLEAN  | No       | Completion flag         |
| completedAt | DATETIME | Yes      | Completion timestamp    |

---

# 5. Column Rules

## id

Primary key.

Auto increment.

Must never be modified after creation.

---

## seriesId

Used to group recurring task instances.

Example:

```text
Morning Yoga
Morning Yoga
Morning Yoga
```

All generated occurrences share the same seriesId.

Non-recurring tasks:

```text
seriesId = null
```

---

## title

Required.

Rules:

* Cannot be empty
* Cannot contain only whitespace
* Maximum length: 200 characters

Validation occurs in Domain Layer.

---

## notes

Optional.

Maximum length: 2000 characters.

---

## category

Stores TaskCategory enum as integer.

Supported values:

| Value | Category |
| ----- | -------- |
| 0     | Health   |
| 1     | Office   |
| 2     | Finance  |
| 3     | Family   |
| 4     | Other    |

---

## priority

Stores TaskPriority enum as integer.

Supported values:

| Value | Priority |
| ----- | -------- |
| 0     | Low      |
| 1     | Medium   |
| 2     | High     |

---

## createdAt

Set when task is created.

Must never change.

---

## updatedAt

Updated whenever task changes.

---

## dueAt

Represents due date and time.

Optional.

---

## reminderAt

Represents reminder date and time.

Optional.

Should normally be earlier than dueAt.

Validation occurs in Domain Layer.

---

## isCompleted

Default:

```text
false
```

---

## completedAt

Rules:

When:

```text
isCompleted = false
```

then:

```text
completedAt = null
```

When:

```text
isCompleted = true
```

then:

```text
completedAt must contain timestamp
```

---

# 6. Indexing Strategy

Version 1 should create indexes on:

## idx_tasks_completed

```text
isCompleted
```

Used by:

* Dashboard
* Archive

---

## idx_tasks_due_at

```text
dueAt
```

Used by:

* Day View
* Week View
* Month View

---

## idx_tasks_category

```text
category
```

Used by:

* Filtering
* Statistics

---

## idx_tasks_priority

```text
priority
```

Used by:

* Filtering
* Sorting

---

## idx_tasks_series

```text
seriesId
```

Used by:

* Recurring tasks
* Future series operations

---

# 7. Date Range Queries

Dashboard uses date-range-based queries.

---

## Day View

Example:

```text
22 Jun 2026
```

Query:

```sql
dueAt >= dayStart
AND
dueAt < dayEnd
```

---

## Week View

Example:

```text
21 Jun 2026 - 27 Jun 2026
```

Query:

```sql
dueAt >= weekStart
AND
dueAt < weekEnd
```

---

## Month View

Example:

```text
Jun 2026
```

Query:

```sql
dueAt >= monthStart
AND
dueAt < monthEnd
```

---

# 8. Archive Queries

Archive is not a table.

Archive query:

```sql
WHERE isCompleted = true
```

Archive supports:

* Category grouping
* Copy As New
* Permanent delete

---

# 9. Statistics Queries

Statistics are computed.

Statistics are never stored.

Example:

```sql
SELECT category,
COUNT(*)
FROM tasks
GROUP BY category
```

---

Completed Count:

```sql
SELECT category,
COUNT(*)
FROM tasks
WHERE isCompleted = true
GROUP BY category
```

---

# 10. Recurring Tasks

Recurring tasks are generated at creation time.

The database does not generate future occurrences.

The database stores generated rows only.

---

## Example

Input:

```text
Morning Yoga
Daily
7 occurrences
```

Generated:

```text
Task 1
Task 2
Task 3
Task 4
Task 5
Task 6
Task 7
```

All share:

```text
seriesId
```

---

# 11. Supported Recurrence Limits

Recurrence occurrence limit bounds are defined at the domain level.
See:
*   👉 **[DOMAIN_SPEC.md](/docs/features/tasks/DOMAIN_SPEC.md#L142-L150)**

Database mapping validations are enforced at the repository contract level.

---

# 12. Copy As New Rules

Copy-as-new field constraints and resetting past dates are managed in domain use cases.
See:
*   👉 **[DOMAIN_SPEC.md](/docs/features/tasks/DOMAIN_SPEC.md#L178-L192)**

---

# 13. Delete Rules

Delete is permanent.

No soft delete.

No recycle bin.

Deleted tasks cannot be recovered.

---

# 14. Migration Strategy

Schema Version:

```text
1
```

Future changes require:

1. Increment schema version
2. Add migration logic
3. Preserve existing user data
4. Update this document

---

# 15. Performance Expectations

Version 1 should comfortably support:

* 10,000+ task records
* Date range queries
* Statistics calculations
* Archive operations

without noticeable UI lag.

---

# 16. Future Considerations

The following are intentionally out of scope for Version 1:

* Task templates
* Multiple reminders
* Attachment support
* Cloud sync
* Shared tasks
* Calendar integration
* AI-generated metadata

These may require schema changes in future versions.

---

# 17. Database Design Principles

Before modifying the schema ask:

1. Can this be calculated instead of stored?
2. Can this remain in a single table?
3. Does this simplify Version 1?
4. Will this make queries easier to understand?

If the answer is no, do not add the field or table.
