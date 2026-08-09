import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smart_todo/core/errors/failures.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';
import 'package:smart_todo/features/task/domain/enums/recurrence_frequency.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';
import 'package:smart_todo/features/task/domain/repositories/task_repository.dart';
import 'package:smart_todo/features/task/domain/use_cases/create_task_use_case.dart';

class MockTaskRepository extends Mock implements TaskRepository {}

class FakeTask extends Fake implements Task {}

void main() {
  late MockTaskRepository mockTaskRepository;
  late CreateTaskUseCase createUseCase;

  setUpAll(() {
    registerFallbackValue(FakeTask());
  });

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    createUseCase = CreateTaskUseCase(mockTaskRepository);
  });

  group('CreateTaskUseCase Validation', () {
    test('throws ValidationFailure when title is empty', () async {
      expect(
        () => createUseCase.execute(
          title: '   ',
          category: TaskCategory.other,
          priority: TaskPriority.low,
        ),
        throwsA(
          isA<ValidationFailure>().having(
            (f) => f.message,
            'message',
            'Title cannot be empty',
          ),
        ),
      );
    });

    test('throws ValidationFailure when title exceeds 200 chars', () async {
      final longTitle = 'a' * 201;
      expect(
        () => createUseCase.execute(
          title: longTitle,
          category: TaskCategory.other,
          priority: TaskPriority.low,
        ),
        throwsA(
          isA<ValidationFailure>().having(
            (f) => f.message,
            'message',
            'Title cannot exceed 200 characters',
          ),
        ),
      );
    });

    test('throws ValidationFailure when notes exceed 2000 chars', () async {
      final longNotes = 'a' * 2001;
      expect(
        () => createUseCase.execute(
          title: 'Valid Title',
          notes: longNotes,
          category: TaskCategory.other,
          priority: TaskPriority.low,
        ),
        throwsA(
          isA<ValidationFailure>().having(
            (f) => f.message,
            'message',
            'Notes cannot exceed 2000 characters',
          ),
        ),
      );
    });

    test(
      'throws ValidationFailure when repeat count is <= 0 for recurring task',
      () async {
        expect(
          () => createUseCase.execute(
            title: 'Valid Title',
            category: TaskCategory.other,
            priority: TaskPriority.low,
            recurrenceFrequency: RecurrenceFrequency.daily,
            repeatCount: 0,
          ),
          throwsA(
            isA<ValidationFailure>().having(
              (f) => f.message,
              'message',
              'Repeat count must be greater than 0 for recurring tasks',
            ),
          ),
        );
      },
    );

    test(
      'throws ValidationFailure when repeat count exceeds daily limit (30)',
      () async {
        expect(
          () => createUseCase.execute(
            title: 'Valid Title',
            category: TaskCategory.other,
            priority: TaskPriority.low,
            recurrenceFrequency: RecurrenceFrequency.daily,
            repeatCount: 31,
          ),
          throwsA(
            isA<ValidationFailure>().having(
              (f) => f.message,
              'message',
              contains('Occurrence limit exceeded'),
            ),
          ),
        );
      },
    );
  });

  group('CreateTaskUseCase Execution', () {
    test('creates a single task successfully', () async {
      when(
        () => mockTaskRepository.createTask(any()),
      ).thenAnswer((_) async => FakeTask());

      await createUseCase.execute(
        title: 'Single Task',
        category: TaskCategory.health,
        priority: TaskPriority.high,
        dueAt: DateTime.utc(2026, 6, 30),
      );

      final captured =
          verify(
                () => mockTaskRepository.createTask(captureAny()),
              ).captured.single
              as Task;
      expect(captured.title, 'Single Task');
      expect(captured.category, TaskCategory.health);
      expect(captured.priority, TaskPriority.high);
      expect(captured.dueAt, DateTime.utc(2026, 6, 30));
      expect(captured.recurrenceFrequency, RecurrenceFrequency.none);
      expect(captured.isCompleted, isFalse);
    });

    test('creates recurring daily tasks successfully', () async {
      when(
        () => mockTaskRepository.createTasks(any()),
      ).thenAnswer((_) async => []);

      final baseDueDate = DateTime.utc(2026, 6, 30, 9, 0);
      final baseReminderDate = DateTime.utc(
        2026,
        6,
        30,
        8,
        0,
      ); // 1 hour earlier

      await createUseCase.execute(
        title: 'Daily Exercise',
        category: TaskCategory.health,
        priority: TaskPriority.medium,
        dueAt: baseDueDate,
        reminderAt: baseReminderDate,
        recurrenceFrequency: RecurrenceFrequency.daily,
        repeatCount: 3,
      );

      final captured =
          verify(
                () => mockTaskRepository.createTasks(captureAny()),
              ).captured.single
              as List<Task>;
      expect(captured.length, 3);

      expect(captured[0].title, 'Daily Exercise - Day 1');
      expect(captured[0].dueAt, baseDueDate);
      expect(captured[0].reminderAt, baseReminderDate);

      expect(captured[1].title, 'Daily Exercise - Day 2');
      expect(captured[1].dueAt, baseDueDate.add(const Duration(days: 1)));
      expect(
        captured[1].reminderAt,
        baseReminderDate.add(const Duration(days: 1)),
      );

      expect(captured[2].title, 'Daily Exercise - Day 3');
      expect(captured[2].dueAt, baseDueDate.add(const Duration(days: 2)));
      expect(
        captured[2].reminderAt,
        baseReminderDate.add(const Duration(days: 2)),
      );
    });
  });
}
