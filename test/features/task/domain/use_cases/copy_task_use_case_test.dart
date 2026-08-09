import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smart_todo/core/errors/failures.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';
import 'package:smart_todo/features/task/domain/enums/recurrence_frequency.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';
import 'package:smart_todo/features/task/domain/repositories/task_repository.dart';
import 'package:smart_todo/features/task/domain/use_cases/copy_task_use_case.dart';

class MockTaskRepository extends Mock implements TaskRepository {}

class FakeTask extends Fake implements Task {}

void main() {
  late MockTaskRepository mockTaskRepository;
  late CopyTaskUseCase copyUseCase;

  setUpAll(() {
    registerFallbackValue(FakeTask());
  });

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    copyUseCase = CopyTaskUseCase(mockTaskRepository);
  });

  test('throws TaskNotFoundFailure when task not found', () async {
    when(
      () => mockTaskRepository.getTaskById(any()),
    ).thenAnswer((_) async => null);

    expect(() => copyUseCase.execute(99), throwsA(isA<TaskNotFoundFailure>()));
  });

  test(
    'copies details and resets completion and past due/reminder time',
    () async {
      final original = Task(
        id: 1,
        title: 'Old Task',
        notes: 'Some notes',
        category: TaskCategory.office,
        priority: TaskPriority.high,
        createdAt: DateTime.utc(2026, 6, 20),
        updatedAt: DateTime.utc(2026, 6, 20),
        recurrenceFrequency: RecurrenceFrequency.daily,
        repeatCount: 10,
        isCompleted: true,
        completedAt: DateTime.utc(2026, 6, 21),
        dueAt: DateTime.utc(2026, 6, 25),
        reminderAt: DateTime.utc(2026, 6, 24),
      );

      when(
        () => mockTaskRepository.getTaskById(1),
      ).thenAnswer((_) async => original);
      when(
        () => mockTaskRepository.createTask(any()),
      ).thenAnswer((_) async => FakeTask());

      await copyUseCase.execute(1);

      final captured =
          verify(
                () => mockTaskRepository.createTask(captureAny()),
              ).captured.single
              as Task;
      expect(captured.id, 0);
      expect(captured.title, 'Old Task');
      expect(captured.notes, 'Some notes');
      expect(captured.category, TaskCategory.office);
      expect(captured.priority, TaskPriority.high);
      expect(captured.isCompleted, isFalse);
      expect(captured.completedAt, isNull);
      expect(captured.dueAt, isNull);
      expect(captured.reminderAt, isNull);
      expect(captured.recurrenceFrequency, RecurrenceFrequency.none);
    },
  );
}
