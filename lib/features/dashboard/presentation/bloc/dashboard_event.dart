import 'package:equatable/equatable.dart';
import 'package:smart_todo/features/task/domain/enums/dashboard_view_mode.dart';
import 'package:smart_todo/features/task/domain/enums/dashboard_sort_option.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';

sealed class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

final class LoadDashboard extends DashboardEvent {
  const LoadDashboard();
}

final class ChangeViewMode extends DashboardEvent {
  final DashboardViewMode mode;
  const ChangeViewMode(this.mode);

  @override
  List<Object?> get props => [mode];
}

final class PreviousRange extends DashboardEvent {
  const PreviousRange();
}

final class NextRange extends DashboardEvent {
  const NextRange();
}

final class ApplyFilter extends DashboardEvent {
  final TaskCategory? category;
  final TaskPriority? priority;
  final bool? isCompleted; // null = all, false = active, true = completed

  const ApplyFilter({this.category, this.priority, this.isCompleted});

  @override
  List<Object?> get props => [category, priority, isCompleted];
}

final class ApplySort extends DashboardEvent {
  final DashboardSortOption sortOption;
  const ApplySort(this.sortOption);

  @override
  List<Object?> get props => [sortOption];
}

final class ToggleTaskCompletionEvent extends DashboardEvent {
  final int taskId;
  final bool currentStatus;
  const ToggleTaskCompletionEvent(this.taskId, this.currentStatus);

  @override
  List<Object?> get props => [taskId, currentStatus];
}

final class DeleteTaskEvent extends DashboardEvent {
  final int taskId;
  const DeleteTaskEvent(this.taskId);

  @override
  List<Object?> get props => [taskId];
}
