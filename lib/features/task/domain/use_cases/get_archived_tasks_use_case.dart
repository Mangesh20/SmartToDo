import 'package:smart_todo/features/task/domain/entities/task.dart';
import 'package:smart_todo/features/task/domain/repositories/task_repository.dart';

class GetArchivedTasksUseCase {
  final TaskRepository taskRepository;

  GetArchivedTasksUseCase(this.taskRepository);

  Future<List<Task>> execute() {
    return taskRepository.getArchivedTasks();
  }
}
