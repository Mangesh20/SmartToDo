import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';

/// Contract interface for future AI suggestion integrations.
abstract class AIRepository {
  /// Analyzes the task title and optional notes to suggest a category.
  Future<TaskCategory> suggestCategory(String title, String? notes);

  /// Analyzes the task title and optional notes to suggest a priority.
  Future<TaskPriority> suggestPriority(String title, String? notes);
}
