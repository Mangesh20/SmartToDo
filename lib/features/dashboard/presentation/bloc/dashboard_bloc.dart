import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_todo/features/statistics/domain/use_cases/get_statistics_use_case.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';
import 'package:smart_todo/features/task/domain/enums/dashboard_view_mode.dart';
import 'package:smart_todo/features/task/domain/enums/dashboard_sort_option.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';
import 'package:smart_todo/features/task/domain/use_cases/complete_task_use_case.dart';
import 'package:smart_todo/features/task/domain/use_cases/delete_task_use_case.dart';
import 'package:smart_todo/features/task/domain/use_cases/get_tasks_by_date_range_use_case.dart';

import 'dashboard_event.dart';
import 'dashboard_state.dart';

export 'dashboard_event.dart';
export 'dashboard_state.dart';

// --- Bloc ---
class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetTasksByDateRangeUseCase getTasksByDateRange;
  final GetStatisticsUseCase getStatistics;
  final CompleteTaskUseCase completeTask;
  final DeleteTaskUseCase deleteTask;

  DashboardBloc({
    required this.getTasksByDateRange,
    required this.getStatistics,
    required this.completeTask,
    required this.deleteTask,
  }) : super(const DashboardInitial()) {
    on<LoadDashboard>(_onLoadDashboard);
    on<ChangeViewMode>(_onChangeViewMode);
    on<PreviousRange>(_onPreviousRange);
    on<NextRange>(_onNextRange);
    on<ApplyFilter>(_onApplyFilter);
    on<ApplySort>(_onApplySort);
    on<ToggleTaskCompletionEvent>(_onToggleTaskCompletion);
    on<DeleteTaskEvent>(_onDeleteTask);
  }

  Future<void> _onLoadDashboard(
    LoadDashboard event,
    Emitter<DashboardState> emit,
  ) async {
    final focused = state is DashboardLoaded
        ? (state as DashboardLoaded).focusedDate
        : DateTime.now();
    final mode = state is DashboardLoaded
        ? (state as DashboardLoaded).viewMode
        : DashboardViewMode.day;
    final sort = state is DashboardLoaded
        ? (state as DashboardLoaded).sortOption
        : DashboardSortOption.dueDate;

    emit(const DashboardLoading());
    await _fetchAndEmit(emit: emit, focused: focused, mode: mode, sort: sort);
  }

  Future<void> _onChangeViewMode(
    ChangeViewMode event,
    Emitter<DashboardState> emit,
  ) async {
    if (state is! DashboardLoaded) return;
    final currentState = state as DashboardLoaded;

    emit(const DashboardLoading());
    await _fetchAndEmit(
      emit: emit,
      focused: currentState.focusedDate,
      mode: event.mode,
      sort: currentState.sortOption,
      categoryFilter: currentState.categoryFilter,
      priorityFilter: currentState.priorityFilter,
      isCompletedFilter: currentState.isCompletedFilter,
    );
  }

  Future<void> _onPreviousRange(
    PreviousRange event,
    Emitter<DashboardState> emit,
  ) async {
    if (state is! DashboardLoaded) return;
    final currentState = state as DashboardLoaded;
    final newDate = _shiftDate(
      currentState.focusedDate,
      currentState.viewMode,
      -1,
    );

    emit(const DashboardLoading());
    await _fetchAndEmit(
      emit: emit,
      focused: newDate,
      mode: currentState.viewMode,
      sort: currentState.sortOption,
      categoryFilter: currentState.categoryFilter,
      priorityFilter: currentState.priorityFilter,
      isCompletedFilter: currentState.isCompletedFilter,
    );
  }

  Future<void> _onNextRange(
    NextRange event,
    Emitter<DashboardState> emit,
  ) async {
    if (state is! DashboardLoaded) return;
    final currentState = state as DashboardLoaded;
    final newDate = _shiftDate(
      currentState.focusedDate,
      currentState.viewMode,
      1,
    );

    emit(const DashboardLoading());
    await _fetchAndEmit(
      emit: emit,
      focused: newDate,
      mode: currentState.viewMode,
      sort: currentState.sortOption,
      categoryFilter: currentState.categoryFilter,
      priorityFilter: currentState.priorityFilter,
      isCompletedFilter: currentState.isCompletedFilter,
    );
  }

  Future<void> _onApplyFilter(
    ApplyFilter event,
    Emitter<DashboardState> emit,
  ) async {
    if (state is! DashboardLoaded) return;
    final currentState = state as DashboardLoaded;

    final filtered = _applyFilterAndSort(
      tasks: currentState.allTasks,
      sort: currentState.sortOption,
      category: event.category,
      priority: event.priority,
      isCompleted: event.isCompleted,
    );

    emit(
      currentState.copyWith(
        filteredTasks: filtered,
        categoryFilter: () => event.category,
        priorityFilter: () => event.priority,
        isCompletedFilter: () => event.isCompleted,
      ),
    );
  }

  Future<void> _onApplySort(
    ApplySort event,
    Emitter<DashboardState> emit,
  ) async {
    if (state is! DashboardLoaded) return;
    final currentState = state as DashboardLoaded;

    final sorted = _applyFilterAndSort(
      tasks: currentState.allTasks,
      sort: event.sortOption,
      category: currentState.categoryFilter,
      priority: currentState.priorityFilter,
      isCompleted: currentState.isCompletedFilter,
    );

    emit(
      currentState.copyWith(
        filteredTasks: sorted,
        sortOption: event.sortOption,
      ),
    );
  }

  Future<void> _onToggleTaskCompletion(
    ToggleTaskCompletionEvent event,
    Emitter<DashboardState> emit,
  ) async {
    if (state is! DashboardLoaded) return;
    final currentState = state as DashboardLoaded;

    try {
      await completeTask.execute(event.taskId, !event.currentStatus);
      // Reload active range
      await _fetchAndEmit(
        emit: emit,
        focused: currentState.focusedDate,
        mode: currentState.viewMode,
        sort: currentState.sortOption,
        categoryFilter: currentState.categoryFilter,
        priorityFilter: currentState.priorityFilter,
        isCompletedFilter: currentState.isCompletedFilter,
      );
    } catch (e) {
      emit(DashboardError('Failed to update task: $e'));
    }
  }

  Future<void> _onDeleteTask(
    DeleteTaskEvent event,
    Emitter<DashboardState> emit,
  ) async {
    if (state is! DashboardLoaded) return;
    final currentState = state as DashboardLoaded;

    try {
      await deleteTask.execute(event.taskId);
      // Reload active range
      await _fetchAndEmit(
        emit: emit,
        focused: currentState.focusedDate,
        mode: currentState.viewMode,
        sort: currentState.sortOption,
        categoryFilter: currentState.categoryFilter,
        priorityFilter: currentState.priorityFilter,
        isCompletedFilter: currentState.isCompletedFilter,
      );
    } catch (e) {
      emit(DashboardError('Failed to delete task: $e'));
    }
  }

  // --- Helper Methods ---

  Future<void> _fetchAndEmit({
    required Emitter<DashboardState> emit,
    required DateTime focused,
    required DashboardViewMode mode,
    required DashboardSortOption sort,
    TaskCategory? categoryFilter,
    TaskPriority? priorityFilter,
    bool? isCompletedFilter,
  }) async {
    try {
      final range = _calculateRange(focused, mode);
      final tasks = await getTasksByDateRange.execute(range.start, range.end);
      final stats = await getStatistics.execute(range.start, range.end);

      final filtered = _applyFilterAndSort(
        tasks: tasks,
        sort: sort,
        category: categoryFilter,
        priority: priorityFilter,
        isCompleted: isCompletedFilter,
      );

      emit(
        DashboardLoaded(
          allTasks: tasks,
          filteredTasks: filtered,
          statistics: stats,
          focusedDate: focused,
          viewMode: mode,
          sortOption: sort,
          categoryFilter: categoryFilter,
          priorityFilter: priorityFilter,
          isCompletedFilter: isCompletedFilter,
        ),
      );
    } catch (e) {
      emit(DashboardError('Failed to load tasks: $e'));
    }
  }

  static _DateRange _calculateRange(DateTime focused, DashboardViewMode mode) {
    switch (mode) {
      case DashboardViewMode.day:
        final start = DateTime(focused.year, focused.month, focused.day);
        final end = start.add(const Duration(days: 1));
        return _DateRange(start, end);
      case DashboardViewMode.week:
        final weekdayOffset = focused.weekday - 1;
        final start = DateTime(
          focused.year,
          focused.month,
          focused.day,
        ).subtract(Duration(days: weekdayOffset));
        final end = start.add(const Duration(days: 7));
        return _DateRange(start, end);
      case DashboardViewMode.month:
        final start = DateTime(focused.year, focused.month, 1);
        final end = DateTime(focused.year, focused.month + 1, 1);
        return _DateRange(start, end);
    }
  }

  DateTime _shiftDate(DateTime base, DashboardViewMode mode, int multiplier) {
    switch (mode) {
      case DashboardViewMode.day:
        return base.add(Duration(days: multiplier));
      case DashboardViewMode.week:
        return base.add(Duration(days: multiplier * 7));
      case DashboardViewMode.month:
        return DateTime(base.year, base.month + multiplier, base.day);
    }
  }

  List<Task> _applyFilterAndSort({
    required List<Task> tasks,
    required DashboardSortOption sort,
    TaskCategory? category,
    TaskPriority? priority,
    bool? isCompleted,
  }) {
    var result = List<Task>.from(tasks);

    // 1. Filter
    if (category != null) {
      result = result.where((t) => t.category == category).toList();
    }
    if (priority != null) {
      result = result.where((t) => t.priority == priority).toList();
    }
    if (isCompleted != null) {
      result = result.where((t) => t.isCompleted == isCompleted).toList();
    }

    // 2. Sort
    switch (sort) {
      case DashboardSortOption.dueDate:
        result.sort((a, b) {
          if (a.dueAt == null && b.dueAt == null) return 0;
          if (a.dueAt == null) return 1;
          if (b.dueAt == null) return -1;
          return a.dueAt!.compareTo(b.dueAt!);
        });
        break;
      case DashboardSortOption.priority:
        // Priority high (index 2) -> medium (1) -> low (0)
        result.sort((a, b) => b.priority.index.compareTo(a.priority.index));
        break;
      case DashboardSortOption.category:
        result.sort((a, b) => a.category.name.compareTo(b.category.name));
        break;
      case DashboardSortOption.aiSuggested:
        // Mock suggestion ordering (reverse priority index for stub illustration)
        result.sort((a, b) => a.priority.index.compareTo(b.priority.index));
        break;
    }

    return result;
  }
}

class _DateRange {
  final DateTime start;
  final DateTime end;
  _DateRange(this.start, this.end);
}
