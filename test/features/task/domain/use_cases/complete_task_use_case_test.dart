import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smart_todo/core/errors/failures.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';
import 'package:smart_todo/features/task/domain/enums/recurrence_frequency.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';
import 'package:smart_todo/features/task/domain/repositories/task_repository.dart';
import 'package:smart_todo/features/task/domain/use_cases/complete_task_use_case.dart';

class MockTaskRepository extends Mock implements TaskRepository {}

class FakeTask extends Fake implements Task {}

void main() {
  late MockTaskRepository mockTaskRepository;
  late CompleteTaskUseCase completeUseCase;

  setUpAll(() {
    registerFallbackValue(FakeTask());
  });

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    completeUseCase = CompleteTaskUseCase(mockTaskRepository);
  });

  test('throws TaskNotFoundFailure when task not found', () async {
    when(
      () => mockTaskRepository.getTaskById(any()),
    ).thenAnswer((_) async => null);

    expect(
      () => completeUseCase.execute(99, true),
      throwsA(isA<TaskNotFoundFailure>()),
    );
  });

  test('completes task and sets completedAt timestamp', () async {
    final original = Task(
      id: 1,
      title: 'Workout',
      category: TaskCategory.health,
      priority: TaskPriority.medium,
      createdAt: DateTime.utc(2026, 6, 29),
      updatedAt: DateTime.utc(2026, 6, 29),
      recurrenceFrequency: RecurrenceFrequency.none,
      repeatCount: 0,
      isCompleted: false,
      completedAt: null,
    );
    // Mock the repository to return the original task when queried by ID
    when(
      () => mockTaskRepository.getTaskById(1),
    ).thenAnswer((_) async => original);
    // Mock the repository to accept an update without throwing an error
    when(() => mockTaskRepository.updateTask(any())).thenAnswer((_) async {});

    await completeUseCase.execute(1, true);

    final captured =
        verify(
              () => mockTaskRepository.updateTask(captureAny()),
            ).captured.single
            as Task;
    expect(captured.isCompleted, isTrue);
    expect(captured.completedAt, isNotNull);
  });
}
