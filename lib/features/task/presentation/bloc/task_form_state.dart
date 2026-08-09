import 'package:equatable/equatable.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';

sealed class TaskFormState extends Equatable {
  const TaskFormState();

  @override
  List<Object?> get props => [];
}

class TaskFormInitial extends TaskFormState {}

class TaskFormSubmitting extends TaskFormState {}

class TaskFormSuccess extends TaskFormState {}

class TaskFormFailure extends TaskFormState {
  final String message;
  const TaskFormFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class AISuggestionsLoaded extends TaskFormState {
  final TaskCategory category;
  final TaskPriority priority;

  const AISuggestionsLoaded({required this.category, required this.priority});

  @override
  List<Object?> get props => [category, priority];
}
