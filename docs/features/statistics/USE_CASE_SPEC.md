# Statistics Use Cases Specification

## Purpose
This document defines the business logic and contract interface for statistics calculations.

---

## 1. GetStatisticsUseCase
*   **Purpose**: Calculates task completion counts per category for the Dashboard.
*   **Inputs**:
    *   `start` (DateTime)
    *   `end` (DateTime)
*   **Business Logic**:
    *   Queries task records within the target date range using `TaskRepository.getTasksByDateRange()`.
    *   Groups the retrieved tasks by category (`TaskCategory`).
    *   For each category, calculates:
        *   `totalCount`: The total number of tasks.
        *   `completedCount`: The number of tasks with `isCompleted == true`.
    *   Returns a list of `CategoryStatistics` objects calculated dynamically in memory.
*   **Failures**: `DatabaseFailure` on repository error.
