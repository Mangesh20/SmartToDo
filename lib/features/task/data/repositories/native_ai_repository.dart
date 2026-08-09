import 'package:flutter/services.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';
import 'package:smart_todo/features/task/domain/repositories/ai_repository.dart';

class NativeAIRepository implements AIRepository {
  static const platform = MethodChannel('com.smart_todo.ai');

  @override
  Future<TaskCategory> suggestCategory(String title, String? notes) async {
    try {
      final String result = await platform.invokeMethod('suggestCategory', {
        'title': title,
        'notes': notes ?? '',
      });
      
      // The CoreML model returns the string label we gave it in the CSV.
      return TaskCategory.values.firstWhere(
        (e) => e.name.toLowerCase() == result.toLowerCase(),
        orElse: () => TaskCategory.other,
      );
    } catch (e) {
      return TaskCategory.other;
    }
  }

  @override
  Future<TaskPriority> suggestPriority(String title, String? notes) async {
    try {
      final String result = await platform.invokeMethod('suggestPriority', {
        'title': title,
        'notes': notes ?? '',
      });
      
      // The CoreML model returns high, medium, or low
      return TaskPriority.values.firstWhere(
        (e) => e.name.toLowerCase() == result.toLowerCase(),
        orElse: () => TaskPriority.medium,
      );
    } catch (e) {
      return TaskPriority.medium;
    }
  }
}
