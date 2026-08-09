import 'package:drift/drift.dart';
import 'package:smart_todo/core/database/app_database.dart' as db;
import 'package:smart_todo/features/task/domain/entities/task.dart' as entity;
import 'package:smart_todo/features/task/domain/enums/recurrence_frequency.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';

class TaskMapper {
  /// Converts a database-specific [db.Task] class to a Domain [entity.Task] entity.
  static entity.Task toEntity(db.Task dbTask) {
    return entity.Task(
      id: dbTask.id,
      seriesId: dbTask.seriesId,
      title: dbTask.title,
      notes: dbTask.notes,
      category: TaskCategory.values[dbTask.category],
      priority: TaskPriority.values[dbTask.priority],
      createdAt: dbTask.createdAt,
      updatedAt: dbTask.updatedAt,
      dueAt: dbTask.dueAt,
      reminderAt: dbTask.reminderAt,
      isCompleted: dbTask.isCompleted,
      completedAt: dbTask.completedAt,
      // Persisted rows represent individual generated instances
      recurrenceFrequency: RecurrenceFrequency.none,
      repeatCount: 0,
    );
  }

  /// Converts a Domain [entity.Task] entity to a database-specific [db.TasksCompanion].
  static db.TasksCompanion toCompanion(entity.Task task) {
    return db.TasksCompanion(
      id: task.id == 0 ? const Value.absent() : Value(task.id),
      seriesId: task.seriesId == null
          ? const Value.absent()
          : Value(task.seriesId),
      title: Value(task.title),
      notes: task.notes == null ? const Value.absent() : Value(task.notes),
      category: Value(task.category.index),
      priority: Value(task.priority.index),
      dueAt: task.dueAt == null ? const Value.absent() : Value(task.dueAt),
      reminderAt: task.reminderAt == null
          ? const Value.absent()
          : Value(task.reminderAt),
      isCompleted: Value(task.isCompleted),
      completedAt: task.completedAt == null
          ? const Value.absent()
          : Value(task.completedAt),
      createdAt: Value(task.createdAt),
      updatedAt: Value(task.updatedAt),
    );
  }
}
