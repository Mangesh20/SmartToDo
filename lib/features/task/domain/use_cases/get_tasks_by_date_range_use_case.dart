import 'package:smart_todo/core/errors/failures.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';
import 'package:smart_todo/features/task/domain/repositories/task_repository.dart';

/// Retrieves active and completed tasks within a date boundary for display on the Dashboard.
///
/// Source: docs/features/tasks/USE_CASE_SPEC.md
class GetTasksByDateRangeUseCase {
  final TaskRepository taskRepository;

  GetTasksByDateRangeUseCase(this.taskRepository);

  Future<List<Task>> execute(DateTime start, DateTime end) async {
    try {
      return await taskRepository.getTasksByDateRange(start, end);
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }
}
