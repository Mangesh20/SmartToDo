import 'package:smart_todo/features/task/domain/entities/task.dart';

/// Contract interface for task data persistence operations.
///
/// Source: docs/features/tasks/REPOSITORY_SPEC.md
abstract class TaskRepository {
  /// Persists a single new task in the database.
  Future<Task> createTask(Task task);

  /// Persists multiple tasks in a single database transaction.
  Future<List<Task>> createTasks(List<Task> tasks);

  /// Updates an existing task's fields in the database.
  Future<void> updateTask(Task task);

  /// Permanently deletes a single task from the database.
  Future<void> deleteTask(int id);

  /// Retrieves a single task by its identifier.
  Future<Task?> getTaskById(int id);

  /// Retrieves all tasks due within a specific time range (inclusive start, exclusive end).
  Future<List<Task>> getTasksByDateRange(DateTime start, DateTime end);

  /// Retrieves all completed tasks for the Archive view.
  Future<List<Task>> getArchivedTasks();
}
