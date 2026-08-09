# Task Feature - UI/UX Specification

This document details the presentation layout, UI components, interaction rules, and mock flows for the Task feature area in Version 1.

---

## 1. Dashboard Layout

The dashboard is the main screen of the application. It consists of three primary sections.

### App Bar
*   **Left Action**: Sort & Filter icon button.
*   **Center Title**: Displays the centered text "Smart Todo".
*   **Right Action**: "Add Task" icon button.

### Date Range Selector
A segmented control is displayed immediately below the App Bar.
```text
Day | Week | Month
```
This control dictates the visible date range window, **not a filter**.

#### Day Mode
Displays tasks due on the selected day.
*   *Format*: `< DD MMM YYYY >` (e.g., `< 22 Jun 2026 >`).

#### Week Mode
Displays tasks due within the active week range.
*   *Format*: `< DD MMM - DD MMM YYYY >` (e.g., `< 21 Jun - 27 Jun 2026 >`).

#### Month Mode
Displays tasks due within the active calendar month.
*   *Format*: `< MMM YYYY >` (e.g., `< Jun 2026 >`).

#### Date Navigation
The previous (`<`) and next (`>`) arrow buttons shift the visible window forward or backward based on the current mode:
*   *Day Mode*: Shifts by $\pm 1$ day.
*   *Week Mode*: Shifts by $\pm 1$ week.
*   *Month Mode*: Shifts by $\pm 1$ month.

### Task List
*   Occupies approximately **70%** of the available screen area.
*   Displays a list of active tasks for the selected date range.

### Statistics Panel
*   Occupies approximately **30%** of the available screen area.
*   Displays category completion progress dynamically computed in memory.
*   *Example*:
    ```text
    Health   15 / 40
    Office   8 / 10
    Finance  3 / 5
    ```

---

## 2. Sort & Filter Rules

Sort and Filter selections operate independently of the Date Range Selector. The Selector controls *which* tasks are visible based on dates, while Sort & Filter controls *how* those tasks are ordered and filtered.

### Supported Sort Options
*   **Due Date**: Chronological ordering.
*   **Priority**: High -> Medium -> Low.
*   **Category**: Grouped alphabetically/conceptually by category.
*   **AI Suggested**: Custom suggestion ordering (stubbed in V1).

### Supported Filters
*   **Category**: All, Health, Office, Finance, Family, Other.
*   **Priority**: All, High, Medium, Low.
*   **Completion Status**: Active, Completed, All.

---

## 3. Archive Screen

The Archive is a presentation filter displaying completed tasks (`isCompleted == true`).

### Archive Actions
*   **Delete Permanently**: Invokes database deletion via `DeleteTaskUseCase`.
*   **Copy As New**:
    *   Copies all fields from the target task *except* `dueAt`, `reminderAt`, `completedAt`, and `isCompleted`.
    *   Navigates the user to the Create Task screen populated with the copied fields.

---

## 4. Create / Edit Task Screen

This screen supports both task creation and modification.

### Input Fields
*   **Task Name**: Text field (Max 200 characters, required).
*   **Category**: Dropdown selecting the category.
*   **Priority**: Segmented control or selector (High, Medium, Low).
*   **Due Date / Time**: Optional date/time picker dialogs.
*   **Reminder**: Optional reminder offset picker.
*   **Notes**: Text area (Max 2000 characters, optional).
*   **Repeat Frequency**: Dropdown selection (None, Daily, Weekly, Monthly, Yearly).
*   **Occurrence Count**: Numeric field input (visible only when Repeat Frequency is not "None").
