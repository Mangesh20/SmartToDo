import 'package:smart_todo/features/task/domain/enums/task_category.dart';

/// Represents statistics for a task category.
///
/// Source: docs/features/tasks/USE_CASE_SPEC.md
class CategoryStatistics {
  final TaskCategory category;
  final int totalCount;
  final int completedCount;

  const CategoryStatistics({
    required this.category,
    required this.totalCount,
    required this.completedCount,
  });
}
