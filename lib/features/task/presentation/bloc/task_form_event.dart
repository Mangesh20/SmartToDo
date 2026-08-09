import 'package:equatable/equatable.dart';
import 'package:smart_todo/features/task/domain/enums/recurrence_frequency.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';

sealed class TaskFormEvent extends Equatable {
  const TaskFormEvent();

  @override
  List<Object?> get props => [];
}

class RequestAISuggestions extends TaskFormEvent {
  final String title;
  final String? notes;

  const RequestAISuggestions({required this.title, this.notes});

  @override
  List<Object?> get props => [title, notes];
}

class SubmitTaskForm extends TaskFormEvent {
  final int? taskId; // Present if editing
  final int? seriesId;
  final String title;
  final String? notes;
  final TaskCategory category;
  final TaskPriority priority;
  final DateTime? dueAt;
  final DateTime? reminderAt;
  final RecurrenceFrequency recurrenceFrequency;
  final int repeatCount;
  final bool isEditMode;

  const SubmitTaskForm({
    this.taskId,
    this.seriesId,
    required this.title,
    this.notes,
    required this.category,
    required this.priority,
    this.dueAt,
    this.reminderAt,
    this.recurrenceFrequency = RecurrenceFrequency.none,
    this.repeatCount = 0,
    required this.isEditMode,
  });

  @override
  List<Object?> get props => [
    taskId,
    seriesId,
    title,
    notes,
    category,
    priority,
    dueAt,
    reminderAt,
    recurrenceFrequency,
    repeatCount,
    isEditMode,
  ];
}
