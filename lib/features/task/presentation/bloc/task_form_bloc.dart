import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_todo/features/task/domain/use_cases/create_task_use_case.dart';
import 'package:smart_todo/features/task/domain/use_cases/suggest_category_use_case.dart';
import 'package:smart_todo/features/task/domain/use_cases/suggest_priority_use_case.dart';
import 'package:smart_todo/features/task/domain/use_cases/update_task_use_case.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';

import 'task_form_event.dart';
import 'task_form_state.dart';

export 'task_form_event.dart';
export 'task_form_state.dart';

class TaskFormBloc extends Bloc<TaskFormEvent, TaskFormState> {
  final CreateTaskUseCase createTaskUseCase;
  final UpdateTaskUseCase updateTaskUseCase;
  final SuggestCategoryUseCase suggestCategoryUseCase;
  final SuggestPriorityUseCase suggestPriorityUseCase;

  TaskFormBloc({
    required this.createTaskUseCase,
    required this.updateTaskUseCase,
    required this.suggestCategoryUseCase,
    required this.suggestPriorityUseCase,
  }) : super(TaskFormInitial()) {
    on<RequestAISuggestions>(_onRequestAISuggestions);
    on<SubmitTaskForm>(_onSubmitTaskForm);
  }

  Future<void> _onRequestAISuggestions(
    RequestAISuggestions event,
    Emitter<TaskFormState> emit,
  ) async {
    if (event.title.trim().isEmpty) return;

    try {
      final category = await suggestCategoryUseCase.execute(
        event.title,
        event.notes,
      );
      final priority = await suggestPriorityUseCase.execute(
        event.title,
        event.notes,
      );
      emit(AISuggestionsLoaded(category: category, priority: priority));
    } catch (e) {
      emit(TaskFormFailure('AI suggestions failed: $e'));
    }
  }



  Future<void> _onSubmitTaskForm(
    SubmitTaskForm event,
    Emitter<TaskFormState> emit,
  ) async {
    emit(TaskFormSubmitting());

    try {
      if (event.isEditMode) {
        if (event.taskId == null) {
          throw Exception('Task ID is required for editing a task');
        }
        final task = Task(
          id: event.taskId!,
          seriesId: event.seriesId,
          title: event.title,
          notes: event.notes,
          category: event.category,
          priority: event.priority,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
          dueAt: event.dueAt,
          reminderAt: event.reminderAt,
          isCompleted: false,
          recurrenceFrequency: event.recurrenceFrequency,
          repeatCount: event.repeatCount,
        );
        await updateTaskUseCase.execute(task);
      } else {
        await createTaskUseCase.execute(
          title: event.title,
          notes: event.notes,
          category: event.category,
          priority: event.priority,
          dueAt: event.dueAt,
          reminderAt: event.reminderAt,
          recurrenceFrequency: event.recurrenceFrequency,
          repeatCount: event.repeatCount,
        );
      }
      emit(TaskFormSuccess());
    } catch (e) {
      emit(TaskFormFailure(e.toString().replaceAll('ValidationFailure: ', '')));
    }
  }
}
