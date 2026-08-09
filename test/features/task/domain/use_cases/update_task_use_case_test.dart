import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smart_todo/core/errors/failures.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';
import 'package:smart_todo/features/task/domain/enums/recurrence_frequency.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';
import 'package:smart_todo/features/task/domain/repositories/task_repository.dart';
import 'package:smart_todo/features/task/domain/use_cases/update_task_use_case.dart';

class MockTaskRepository extends Mock implements TaskRepository {}

class FakeTask extends Fake implements Task {}

void main() {
  late MockTaskRepository mockTaskRepository;
  late UpdateTaskUseCase updateUseCase;

  setUpAll(() {
    registerFallbackValue(FakeTask());
  });

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    updateUseCase = UpdateTaskUseCase(mockTaskRepository);
  });

  test('throws ValidationFailure on invalid update (empty title)', () async {
    final task = Task(
      id: 1,
      title: '  ',
      category: TaskCategory.family,
      priority: TaskPriority.low,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      recurrenceFrequency: RecurrenceFrequency.none,
      repeatCount: 0,
      isCompleted: false,
    );

    expect(
      () => updateUseCase.execute(task),
      throwsA(isA<ValidationFailure>()),
    );
  });

  test('successfully executes update on repository', () async {
    when(() => mockTaskRepository.updateTask(any())).thenAnswer((_) async {});

    final task = Task(
      id: 1,
      title: 'Valid Task',
      category: TaskCategory.family,
      priority: TaskPriority.low,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      recurrenceFrequency: RecurrenceFrequency.none,
      repeatCount: 0,
      isCompleted: false,
    );

    await updateUseCase.execute(task);

    verify(() => mockTaskRepository.updateTask(task)).called(1);
  });
}
