import 'package:equatable/equatable.dart';
import 'package:smart_todo/features/statistics/domain/entities/category_statistic.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';
import 'package:smart_todo/features/task/domain/enums/dashboard_view_mode.dart';
import 'package:smart_todo/features/task/domain/enums/dashboard_sort_option.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';

sealed class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

final class DashboardInitial extends DashboardState {
  const DashboardInitial();
}

final class DashboardLoading extends DashboardState {
  const DashboardLoading();
}

final class DashboardLoaded extends DashboardState {
  final List<Task> allTasks; // unfiltered
  final List<Task> filteredTasks;
  final List<CategoryStatistics> statistics;
  final DateTime focusedDate;
  final DashboardViewMode viewMode;
  final DashboardSortOption sortOption;
  final TaskCategory? categoryFilter;
  final TaskPriority? priorityFilter;
  final bool? isCompletedFilter;

  const DashboardLoaded({
    required this.allTasks,
    required this.filteredTasks,
    required this.statistics,
    required this.focusedDate,
    required this.viewMode,
    required this.sortOption,
    this.categoryFilter,
    this.priorityFilter,
    this.isCompletedFilter,
  });

  @override
  List<Object?> get props => [
    allTasks,
    filteredTasks,
    statistics,
    focusedDate,
    viewMode,
    sortOption,
    categoryFilter,
    priorityFilter,
    isCompletedFilter,
  ];

  DashboardLoaded copyWith({
    List<Task>? allTasks,
    List<Task>? filteredTasks,
    List<CategoryStatistics>? statistics,
    DateTime? focusedDate,
    DashboardViewMode? viewMode,
    DashboardSortOption? sortOption,
    TaskCategory? Function()? categoryFilter,
    TaskPriority? Function()? priorityFilter,
    bool? Function()? isCompletedFilter,
  }) {
    return DashboardLoaded(
      allTasks: allTasks ?? this.allTasks,
      filteredTasks: filteredTasks ?? this.filteredTasks,
      statistics: statistics ?? this.statistics,
      focusedDate: focusedDate ?? this.focusedDate,
      viewMode: viewMode ?? this.viewMode,
      sortOption: sortOption ?? this.sortOption,
      categoryFilter: categoryFilter != null
          ? categoryFilter()
          : this.categoryFilter,
      priorityFilter: priorityFilter != null
          ? priorityFilter()
          : this.priorityFilter,
      isCompletedFilter: isCompletedFilter != null
          ? isCompletedFilter()
          : this.isCompletedFilter,
    );
  }
}

final class DashboardError extends DashboardState {
  final String message;
  const DashboardError(this.message);

  @override
  List<Object?> get props => [message];
}
