import 'package:equatable/equatable.dart';

sealed class ArchiveEvent extends Equatable {
  const ArchiveEvent();

  @override
  List<Object?> get props => [];
}

final class LoadArchive extends ArchiveEvent {
  const LoadArchive();
}

final class DeleteArchivedTask extends ArchiveEvent {
  final int taskId;
  const DeleteArchivedTask(this.taskId);

  @override
  List<Object?> get props => [taskId];
}
