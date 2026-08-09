# Task Repository Specification

## Purpose
This document defines the contract for the `TaskRepository` interface. It lives in the Domain Layer of the Task feature and serves as the single source of truth for all task-related persistence boundaries.

The implementation class `TaskRepositoryImpl` lives in the Data Layer and is responsible for bridging this contract to the SQLite/Drift database.

---

## Technical Constraints
*   **Architecture Flow**: Interface decoupling, folder locations, and dependency structures must strictly align with the central [ARCHITECTURE.md](/docs/architecture/ARCHITECTURE.md).
*   **Data Models**: It must accept and return clean domain `Task` entities. No database Companions or raw SQL rows are exposed through this contract.

---

## Method Signatures

### 1. createTask
*   **Signature**: `Future<Task> createTask(Task task)`
*   **Purpose**: Persists a single new task in the database.
*   **Behavior**:
    *   Generates a new database ID.
    *   Returns the fully persisted `Task` object with the assigned ID.
*   **Failures**: Throws `DatabaseFailure` on persistence error.

### 2. createTasks
*   **Signature**: `Future<List<Task>> createTasks(List<Task> tasks)`
*   **Purpose**: Persists multiple tasks in a single database transaction. Typically used during recurring task generation.
*   **Behavior**:
    *   Ensures atomic execution (if one insert fails, all must roll back).
    *   Returns the list of persisted `Task` objects with assigned database IDs.
*   **Failures**: Throws `DatabaseFailure` on persistence error.

### 3. updateTask
*   **Signature**: `Future<void> updateTask(Task task)`
*   **Purpose**: Updates an existing task's fields in the database.
*   **Behavior**:
    *   Identifies the row using `task.id`.
    *   Updates all mutable fields and sets the `updatedAt` timestamp.
*   **Failures**: Throws `TaskNotFoundFailure` if `task.id` is not found, or `DatabaseFailure` on SQL error.

### 4. deleteTask
*   **Signature**: `Future<void> deleteTask(int id)`
*   **Purpose**: Permanently deletes a single task from the database.
*   **Behavior**:
    *   Deletes the row matching `id`.
    *   Note: No soft-delete is supported in Version 1.
*   **Failures**: Throws `DatabaseFailure` on SQL error.

### 5. getTaskById
*   **Signature**: `Future<Task?> getTaskById(int id)`
*   **Purpose**: Retrieves a single task by its identifier.
*   **Behavior**:
    *   Returns the mapped `Task` domain model if found, otherwise returns `null`.
*   **Failures**: Throws `DatabaseFailure` on database errors.

### 6. getTasksByDateRange
*   **Signature**: `Future<List<Task>> getTasksByDateRange(DateTime start, DateTime end)`
*   **Purpose**: Retrieves all tasks due within a specific time range.
*   **Behavior**:
    *   Queries `dueAt >= start AND dueAt < end`.
    *   Used by the Dashboard segmented controls (Day, Week, Month views).
*   **Failures**: Throws `DatabaseFailure` on database errors.

### 7. getArchivedTasks
*   **Signature**: `Future<List<Task>> getArchivedTasks()`
*   **Purpose**: Retrieves all completed tasks for the Archive view.
*   **Behavior**:
    *   Queries `isCompleted = true`.
*   **Failures**: Throws `DatabaseFailure` on database errors.
