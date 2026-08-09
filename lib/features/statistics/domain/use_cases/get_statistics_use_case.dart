import 'package:smart_todo/core/errors/failures.dart';
import 'package:smart_todo/features/statistics/domain/entities/category_statistic.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/repositories/task_repository.dart';

/// Calculates completion counts per category for the Dashboard panel.
///
/// Source: docs/features/tasks/USE_CASE_SPEC.md
class GetStatisticsUseCase {
  final TaskRepository taskRepository;

  GetStatisticsUseCase(this.taskRepository);

  Future<List<CategoryStatistics>> execute(DateTime start, DateTime end) async {
    try {
      final tasks = await taskRepository.getTasksByDateRange(start, end);

      final Map<TaskCategory, int> totalCounts = {};
      final Map<TaskCategory, int> completedCounts = {};

      for (final category in TaskCategory.values) {
        totalCounts[category] = 0;
        completedCounts[category] = 0;
      }

      for (final task in tasks) {
        totalCounts[task.category] = totalCounts[task.category]! + 1;
        if (task.isCompleted) {
          completedCounts[task.category] = completedCounts[task.category]! + 1;
        }
      }

      return TaskCategory.values.map((category) {
        return CategoryStatistics(
          category: category,
          totalCount: totalCounts[category]!,
          completedCount: completedCounts[category]!,
        );
      }).toList();
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }
}
