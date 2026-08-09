import 'package:smart_todo/core/errors/failures.dart';
import 'package:smart_todo/features/task/domain/repositories/notification_repository.dart';
import 'package:smart_todo/features/task/domain/repositories/task_repository.dart';

/// Coordinates permanent task deletion and reminder cancellation.
///
/// Source: docs/features/tasks/USE_CASE_SPEC.md
class DeleteTaskUseCase {
  final TaskRepository taskRepository;
  final NotificationRepository notificationRepository;

  DeleteTaskUseCase({
    required this.taskRepository,
    required this.notificationRepository,
  });

  Future<void> execute(int taskId) async {
    try {
      await taskRepository.deleteTask(taskId);
      await notificationRepository.cancelReminder(taskId);
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }
}
