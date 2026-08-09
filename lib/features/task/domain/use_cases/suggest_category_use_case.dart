import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/repositories/ai_repository.dart';

class SuggestCategoryUseCase {
  final AIRepository aiRepository;

  SuggestCategoryUseCase(this.aiRepository);

  Future<TaskCategory> execute(String title, String? notes) {
    return aiRepository.suggestCategory(title, notes);
  }
}
