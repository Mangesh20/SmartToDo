import 'package:smart_todo/core/errors/failures.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';
import 'package:smart_todo/features/task/domain/repositories/task_repository.dart';

/// Coordinates modifications to an existing task entity.
///
/// Source: docs/features/tasks/USE_CASE_SPEC.md
class UpdateTaskUseCase {
  final TaskRepository taskRepository;

  UpdateTaskUseCase(this.taskRepository);

  Future<void> execute(Task task) async {
    if (task.title.trim().isEmpty) {
      throw const ValidationFailure('Title cannot be empty');
    }
    if (task.title.length > 200) {
      throw const ValidationFailure('Title cannot exceed 200 characters');
    }
    if (task.notes != null && task.notes!.length > 2000) {
      throw const ValidationFailure('Notes cannot exceed 2000 characters');
    }

    try {
      await taskRepository.updateTask(task);
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }
}
