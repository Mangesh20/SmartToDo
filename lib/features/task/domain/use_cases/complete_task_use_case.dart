import 'package:smart_todo/core/errors/failures.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';
import 'package:smart_todo/features/task/domain/repositories/task_repository.dart';

/// Marks a task complete or incomplete.
///
/// Source: docs/features/tasks/USE_CASE_SPEC.md
class CompleteTaskUseCase {
  final TaskRepository taskRepository;

  CompleteTaskUseCase(this.taskRepository);

  Future<void> execute(int taskId, bool isCompleted) async {
    final task = await taskRepository.getTaskById(taskId);
    if (task == null) {
      throw const TaskNotFoundFailure('Task not found');
    }

    final updatedTask = Task(
      id: task.id,
      title: task.title,
      notes: task.notes,
      category: task.category,
      priority: task.priority,
      createdAt: task.createdAt,
      updatedAt: DateTime.now(),
      dueAt: task.dueAt,
      reminderAt: task.reminderAt,
      isCompleted: isCompleted,
      completedAt: isCompleted ? DateTime.now() : null,
      recurrenceFrequency: task.recurrenceFrequency,
      repeatCount: task.repeatCount,
    );

    try {
      await taskRepository.updateTask(updatedTask);
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }
}
