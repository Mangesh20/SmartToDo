import 'package:equatable/equatable.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';

sealed class ArchiveState extends Equatable {
  const ArchiveState();

  @override
  List<Object?> get props => [];
}

final class ArchiveInitial extends ArchiveState {
  const ArchiveInitial();
}

final class ArchiveLoading extends ArchiveState {
  const ArchiveLoading();
}

final class ArchiveLoaded extends ArchiveState {
  final List<Task> archivedTasks;
  const ArchiveLoaded(this.archivedTasks);

  @override
  List<Object?> get props => [archivedTasks];
}

final class ArchiveError extends ArchiveState {
  final String message;
  const ArchiveError(this.message);

  @override
  List<Object?> get props => [message];
}
