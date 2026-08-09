import 'package:smart_todo/core/errors/failures.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';
import 'package:smart_todo/features/task/domain/enums/recurrence_frequency.dart';
import 'package:smart_todo/features/task/domain/repositories/task_repository.dart';

/// Copies an archived task to create a new task form.
///
/// Source: docs/features/tasks/USE_CASE_SPEC.md
class CopyTaskUseCase {
  final TaskRepository taskRepository;

  CopyTaskUseCase(this.taskRepository);

  Future<Task> execute(int taskId) async {
    final task = await taskRepository.getTaskById(taskId);
    if (task == null) {
      throw const TaskNotFoundFailure('Task not found');
    }

    final now = DateTime.now();
    DateTime? dueAt = task.dueAt;
    if (dueAt != null && dueAt.isBefore(now)) {
      dueAt = null;
    }

    DateTime? reminderAt = task.reminderAt;
    if (reminderAt != null && reminderAt.isBefore(now)) {
      reminderAt = null;
    }

    final copiedTask = Task(
      id: 0,
      title: task.title,
      notes: task.notes,
      category: task.category,
      priority: task.priority,
      createdAt: now,
      updatedAt: now,
      dueAt: dueAt,
      reminderAt: reminderAt,
      isCompleted: false,
      completedAt: null,
      recurrenceFrequency: RecurrenceFrequency.none,
      repeatCount: 0,
    );

    try {
      return await taskRepository.createTask(copiedTask);
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }
}
