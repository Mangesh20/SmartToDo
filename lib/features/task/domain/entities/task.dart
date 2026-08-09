import 'package:smart_todo/features/task/domain/enums/recurrence_frequency.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';

class Task {
  final int id;

  final int? seriesId;

  final String title;

  final String? notes;

  final TaskCategory category;

  final TaskPriority priority;

  final DateTime createdAt;

  final DateTime updatedAt;

  final DateTime? dueAt;

  final DateTime? reminderAt;

  final bool isCompleted;

  final DateTime? completedAt;

  final RecurrenceFrequency recurrenceFrequency;

  final int repeatCount;

  bool get isOverdue {
    if (dueAt == null) return false;

    return !isCompleted && dueAt!.isBefore(DateTime.now());
  }

  bool get hasReminder {
    return reminderAt != null;
  }

  bool get isRecurring {
    return recurrenceFrequency != RecurrenceFrequency.none;
  }

  const Task({
    required this.id,
    this.seriesId,
    required this.title,
    this.notes,
    required this.category,
    required this.priority,
    required this.createdAt,
    required this.updatedAt,
    this.dueAt,
    this.reminderAt,
    required this.isCompleted,
    this.completedAt,
    required this.recurrenceFrequency,
    required this.repeatCount,
  });

  Task copyWith({
    int? id,
    int? seriesId,
    String? title,
    String? notes,
    TaskCategory? category,
    TaskPriority? priority,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? dueAt,
    DateTime? reminderAt,
    bool? isCompleted,
    DateTime? completedAt,
    RecurrenceFrequency? recurrenceFrequency,
    int? repeatCount,
  }) {
    return Task(
      id: id ?? this.id,
      seriesId: seriesId ?? this.seriesId,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      dueAt: dueAt ?? this.dueAt,
      reminderAt: reminderAt ?? this.reminderAt,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
      recurrenceFrequency: recurrenceFrequency ?? this.recurrenceFrequency,
      repeatCount: repeatCount ?? this.repeatCount,
    );
  }
}
