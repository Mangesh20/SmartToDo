import 'package:smart_todo/features/task/domain/enums/task_priority.dart';
import 'package:smart_todo/features/task/domain/repositories/ai_repository.dart';

class SuggestPriorityUseCase {
  final AIRepository aiRepository;

  SuggestPriorityUseCase(this.aiRepository);

  Future<TaskPriority> execute(String title, String? notes) {
    return aiRepository.suggestPriority(title, notes);
  }
}
