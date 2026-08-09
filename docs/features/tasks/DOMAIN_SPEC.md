# Task Domain Specification

## Purpose

This document defines the business model of a Task.

It is the source of truth for all Domain Layer implementations related to the Task feature.

---

# Domain Enums

## TaskCategory

Represents the business category of a task.

Allowed values:

* Health
* Office
* Finance
* Family
* Other

The order of values is not significant.

---

## TaskPriority

Represents the business priority.

Allowed values:

* Low
* Medium
* High

Higher priority indicates greater urgency.

---

## RecurrenceFrequency

Represents how often a recurring task repeats.

Allowed values:

* None
* Daily
* Weekly
* Monthly
* Yearly

---

## DashboardViewMode

Represents the selected dashboard date range.

Allowed values:

* Day
* Week
* Month

---

## DashboardSortOption

Represents dashboard sorting.

Allowed values:

* Due Date
* Priority
* Category
* AI Suggested

---

# Task Entity

A Task represents one actionable work item.

Each recurrence instance is stored as an independent Task.

Recurring tasks are generated only during task creation.

No recurrence calculations occur after creation.

---

# Business Rules

## General

* Every Task has a unique identifier.
* Title is mandatory.
* Notes are optional.
* Category is mandatory.
* Priority is mandatory.
* Creation date is mandatory.
* Updated date is mandatory.
* Due date is optional.
* Reminder date is optional.

---

## Completion

A completed Task:

* has `isCompleted = true`
* must contain `completedAt`

An incomplete Task:

* has `isCompleted = false`
* must not contain `completedAt`

---

## Recurrence

Recurrence is configured only during task creation.

After creation:

* recurrence settings are not stored
* generated Tasks behave as independent tasks

Generation limits:

| Frequency | Maximum Instances |
| --------- | ----------------- |
| Daily     | 30                |
| Weekly    | 20                |
| Monthly   | 12                |
| Yearly    | 5                 |

---

## Dashboard

Dashboard displays tasks only within the selected date range.

Available views:

* Day
* Week
* Month

Dashboard sorting is independent of date range selection.

---

## Archive

Completed tasks belong to Archive.

Archive supports:

* Delete
* Copy as New

Delete permanently removes the task.

Copy as New creates a new task using:

* Title
* Notes
* Category
* Priority

The copied task must not reuse:

* Due date if it is in the past
* Reminder if it is in the past
* Completion state
* Completion timestamp

---

# Domain Boundaries

The Domain Layer must not know:

* SQLite
* Drift
* DAO
* Flutter Widgets
* Bloc
* Local Notifications

The Domain Layer defines business concepts only.

---

# Source of Truth

This document is the authoritative source for:

* Domain enums
* Domain entity rules
* Business rules
* Task lifecycle
