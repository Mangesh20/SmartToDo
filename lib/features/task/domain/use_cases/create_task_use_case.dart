import 'package:smart_todo/core/errors/failures.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';
import 'package:smart_todo/features/task/domain/enums/recurrence_frequency.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';
import 'package:smart_todo/features/task/domain/repositories/task_repository.dart';

/// Orchestrates the validation and creation of a new task, including recurring occurrences.
///
/// Source: docs/features/tasks/USE_CASE_SPEC.md
class CreateTaskUseCase {
  final TaskRepository taskRepository;

  CreateTaskUseCase(this.taskRepository);

  Future<void> execute({
    required String title,
    String? notes,
    required TaskCategory category,
    required TaskPriority priority,
    DateTime? dueAt,
    DateTime? reminderAt,
    RecurrenceFrequency recurrenceFrequency = RecurrenceFrequency.none,
    int repeatCount = 0,
  }) async {
    // 1. Validation
    if (title.trim().isEmpty) {
      throw const ValidationFailure('Title cannot be empty');
    }
    if (title.length > 200) {
      throw const ValidationFailure('Title cannot exceed 200 characters');
    }
    if (notes != null && notes.length > 2000) {
      throw const ValidationFailure('Notes cannot exceed 2000 characters');
    }

    if (recurrenceFrequency != RecurrenceFrequency.none) {
      // Enforce limits
      int maxInstances = 0;
      switch (recurrenceFrequency) {
        case RecurrenceFrequency.daily:
          maxInstances = 30;
          break;
        case RecurrenceFrequency.weekly:
          maxInstances = 20;
          break;
        case RecurrenceFrequency.monthly:
          maxInstances = 12;
          break;
        case RecurrenceFrequency.yearly:
          maxInstances = 5;
          break;
        case RecurrenceFrequency.none:
          break;
      }
      if (repeatCount <= 0) {
        throw const ValidationFailure(
          'Repeat count must be greater than 0 for recurring tasks',
        );
      }
      if (repeatCount > maxInstances) {
        throw ValidationFailure(
          'Occurrence limit exceeded for $recurrenceFrequency. Max is $maxInstances.',
        );
      }

      // Generate series tasks
      final List<Task> tasksToCreate = [];
      final int seriesId = DateTime.now().millisecondsSinceEpoch;

      for (int i = 1; i <= repeatCount; i++) {
        // Calculate due date
        DateTime? occurrenceDueAt;
        if (dueAt != null) {
          switch (recurrenceFrequency) {
            case RecurrenceFrequency.daily:
              occurrenceDueAt = dueAt.add(Duration(days: i - 1));
              break;
            case RecurrenceFrequency.weekly:
              occurrenceDueAt = dueAt.add(Duration(days: (i - 1) * 7));
              break;
            case RecurrenceFrequency.monthly:
              occurrenceDueAt = DateTime(
                dueAt.year,
                dueAt.month + (i - 1),
                dueAt.day,
                dueAt.hour,
                dueAt.minute,
                dueAt.second,
              );
              break;
            case RecurrenceFrequency.yearly:
              occurrenceDueAt = DateTime(
                dueAt.year + (i - 1),
                dueAt.month,
                dueAt.day,
                dueAt.hour,
                dueAt.minute,
                dueAt.second,
              );
              break;
            case RecurrenceFrequency.none:
              break;
          }
        }

        // Calculate reminder date relative to the new due date
        DateTime? occurrenceReminderAt;
        if (reminderAt != null && dueAt != null && occurrenceDueAt != null) {
          final difference = dueAt.difference(reminderAt);
          occurrenceReminderAt = occurrenceDueAt.subtract(difference);
        }

        // Title suffix logic
        String occurrenceTitle = title;
        if (recurrenceFrequency == RecurrenceFrequency.daily ||
            recurrenceFrequency == RecurrenceFrequency.weekly) {
          occurrenceTitle = '$title - Day $i';
        } else if (recurrenceFrequency == RecurrenceFrequency.monthly ||
            recurrenceFrequency == RecurrenceFrequency.yearly) {
          occurrenceTitle = '$title - Occur $i';
        }

        tasksToCreate.add(
          Task(
            id: 0,
            seriesId: seriesId,
            title: occurrenceTitle,
            notes: notes,
            category: category,
            priority: priority,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
            dueAt: occurrenceDueAt,
            reminderAt: occurrenceReminderAt,
            isCompleted: false,
            completedAt: null,
            recurrenceFrequency: recurrenceFrequency,
            repeatCount: repeatCount,
          ),
        );
      }

      try {
        await taskRepository.createTasks(tasksToCreate);
      } catch (e) {
        throw DatabaseFailure(e.toString());
      }
    } else {
      // Create single task
      final task = Task(
        id: 0,
        title: title,
        notes: notes,
        category: category,
        priority: priority,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        dueAt: dueAt,
        reminderAt: reminderAt,
        isCompleted: false,
        completedAt: null,
        recurrenceFrequency: RecurrenceFrequency.none,
        repeatCount: 0,
      );
      try {
        await taskRepository.createTask(task);
      } catch (e) {
        throw DatabaseFailure(e.toString());
      }
    }
  }
}
