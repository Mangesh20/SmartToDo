import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';
import 'package:smart_todo/features/task/domain/repositories/ai_repository.dart';

class MockAIRepository implements AIRepository {
  @override
  Future<TaskCategory> suggestCategory(String title, String? notes) async {
    // Simulate minor delay
    await Future.delayed(const Duration(milliseconds: 300));
    final normalized = '${title.toLowerCase()} ${notes?.toLowerCase() ?? ''}';

    if (normalized.contains('gym') ||
        normalized.contains('run') ||
        normalized.contains('workout') ||
        normalized.contains('exercise') ||
        normalized.contains('doctor') ||
        normalized.contains('health') ||
        normalized.contains('meds')) {
      return TaskCategory.health;
    }

    if (normalized.contains('work') ||
        normalized.contains('office') ||
        normalized.contains('meeting') ||
        normalized.contains('report') ||
        normalized.contains('boss') ||
        normalized.contains('project') ||
        normalized.contains('code') ||
        normalized.contains('sprint')) {
      return TaskCategory.office;
    }

    if (normalized.contains('buy') ||
        normalized.contains('pay') ||
        normalized.contains('rent') ||
        normalized.contains('finance') ||
        normalized.contains('money') ||
        normalized.contains('bill') ||
        normalized.contains('bank') ||
        normalized.contains('cash')) {
      return TaskCategory.finance;
    }

    if (normalized.contains('mom') ||
        normalized.contains('dad') ||
        normalized.contains('family') ||
        normalized.contains('kid') ||
        normalized.contains('wife') ||
        normalized.contains('sister') ||
        normalized.contains('brother') ||
        normalized.contains('home')) {
      return TaskCategory.family;
    }

    return TaskCategory.other;
  }

  @override
  Future<TaskPriority> suggestPriority(String title, String? notes) async {
    // Simulate minor delay
    await Future.delayed(const Duration(milliseconds: 300));
    final normalized = '${title.toLowerCase()} ${notes?.toLowerCase() ?? ''}';

    if (normalized.contains('urgent') ||
        normalized.contains('asap') ||
        normalized.contains('important') ||
        normalized.contains('critical') ||
        normalized.contains('blocker')) {
      return TaskPriority.high;
    }

    if (normalized.contains('later') ||
        normalized.contains('backlog') ||
        normalized.contains('low') ||
        normalized.contains('someday')) {
      return TaskPriority.low;
    }

    return TaskPriority.medium;
  }
}
