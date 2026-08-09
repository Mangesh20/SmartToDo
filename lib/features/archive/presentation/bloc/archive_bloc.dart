import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_todo/features/task/domain/use_cases/get_archived_tasks_use_case.dart';
import 'package:smart_todo/features/task/domain/use_cases/delete_task_use_case.dart';

import 'archive_event.dart';
import 'archive_state.dart';

export 'archive_event.dart';
export 'archive_state.dart';

class ArchiveBloc extends Bloc<ArchiveEvent, ArchiveState> {
  final GetArchivedTasksUseCase getArchivedTasksUseCase;
  final DeleteTaskUseCase deleteTaskUseCase;

  ArchiveBloc({
    required this.getArchivedTasksUseCase,
    required this.deleteTaskUseCase,
  }) : super(const ArchiveInitial()) {
    on<LoadArchive>(_onLoadArchive);
    on<DeleteArchivedTask>(_onDeleteArchivedTask);
  }

  Future<void> _onLoadArchive(
    LoadArchive event,
    Emitter<ArchiveState> emit,
  ) async {
    emit(const ArchiveLoading());
    try {
      final tasks = await getArchivedTasksUseCase.execute();
      emit(ArchiveLoaded(tasks));
    } catch (e) {
      emit(ArchiveError('Failed to load archive: $e'));
    }
  }

  Future<void> _onDeleteArchivedTask(
    DeleteArchivedTask event,
    Emitter<ArchiveState> emit,
  ) async {
    try {
      await deleteTaskUseCase.execute(event.taskId);
      add(const LoadArchive());
    } catch (e) {
      emit(ArchiveError('Failed to delete archived task: $e'));
    }
  }
}
