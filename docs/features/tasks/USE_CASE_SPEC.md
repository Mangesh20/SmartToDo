# Task Use Cases Specification

## Purpose
This document defines the interface and business requirements for all Use Cases in the Task feature domain layer. Use cases coordinate the business rules of the domain and direct repositories and services to perform actions.

---

## 1. CreateTaskUseCase
*   **Purpose**: Orchestrates the validation and creation of a new task, including recurring occurrences.
*   **Inputs**:
    *   `title` (mandatory, 1-200 chars)
    *   `notes` (optional, max 2000 chars)
    *   `category` (mandatory `TaskCategory`)
    *   `priority` (mandatory `TaskPriority`)
    *   `dueAt` (optional)
    *   `reminderAt` (optional)
    *   `recurrenceFrequency` (optional `RecurrenceFrequency`, default `none`)
    *   `repeatCount` (optional `int`, default 0)
*   **Business Logic**:
    *   Validates input: Throws `ValidationFailure` if `title` is empty, or if recurrence limits are exceeded:
        *   Daily: max 30 occurrences
        *   Weekly: max 20 occurrences
        *   Monthly: max 12 occurrences
        *   Yearly: max 5 occurrences
    *   **Single Task Generation**: If `recurrenceFrequency` is `none`, maps fields to a new `Task` entity and calls `TaskRepository.createTask()`.
    *   **Recurring Task Generation**: If `recurrenceFrequency` is not `none`:
        *   Generates a unique `seriesId` (e.g. timestamp or unique hash).
        *   Generates a list of `Task` instances incrementing due dates according to the frequency.
        *   Format occurrence titles as: `[original_title] - Day [X]` (for Daily/Weekly) or `[original_title] - Occur [X]` (for Monthly/Yearly) to align with dashboard guidelines.
        *   Calls `TaskRepository.createTasks()` to persist the list atomically.
*   **Failures**: `ValidationFailure` (input issues), `DatabaseFailure` (persistence issues).

---

## 2. UpdateTaskUseCase
*   **Purpose**: Coordinates modifications to an existing task entity.
*   **Inputs**:
    *   `Task` (the updated entity)
*   **Business Logic**:
    *   Ensures validation rules (title length, notes length) are met on the updated object.
    *   Invokes `TaskRepository.updateTask()`.
*   **Failures**: `ValidationFailure`, `TaskNotFoundFailure`, `DatabaseFailure`.

---

## 3. DeleteTaskUseCase
*   **Purpose**: Coordinates permanent task deletion.
*   **Inputs**:
    *   `taskId` (int)
*   **Business Logic**:
    *   Calls `TaskRepository.deleteTask()`.
    *   Removes any scheduled local reminders via `NotificationRepository.cancelReminder()`.
*   **Failures**: `DatabaseFailure`.

---

## 4. CompleteTaskUseCase
*   **Purpose**: Marks a task complete or incomplete.
*   **Inputs**:
    *   `taskId` (int)
    *   `isCompleted` (bool)
*   **Business Logic**:
    *   Fetches the existing task.
    *   If `isCompleted` is `true`: sets `isCompleted = true` and `completedAt = DateTime.now()`.
    *   If `isCompleted` is `false`: sets `isCompleted = false` and `completedAt = null`.
    *   Invokes `TaskRepository.updateTask()`.
*   **Failures**: `TaskNotFoundFailure`, `DatabaseFailure`.

---

## 5. CopyTaskUseCase (Copy as New)
*   **Purpose**: Copies an archived task to create a new task form.
*   **Inputs**:
    *   `taskId` (int)
*   **Business Logic**:
    *   Fetches the original task from the archive.
    *   Copies title, notes, category, and priority.
    *   Clears completion status (`isCompleted = false`, `completedAt = null`).
    *   If `dueAt` or `reminderAt` of the original task are in the past, clears them (must not copy past schedules).
    *   Saves the resulting entity as a new Task via `TaskRepository.createTask()`.
*   **Failures**: `TaskNotFoundFailure`, `DatabaseFailure`.

---

## 6. GetTasksByDateRangeUseCase
*   **Purpose**: Retrieves active and completed tasks within a date boundary for display on the Dashboard.
*   **Inputs**:
    *   `start` (DateTime)
    *   `end` (DateTime)
*   **Business Logic**:
    *   Fetches tasks via `TaskRepository.getTasksByDateRange()`.
*   **Failures**: `DatabaseFailure`.


