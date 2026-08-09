import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';
import 'package:smart_todo/features/task/domain/enums/recurrence_frequency.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';
import 'package:smart_todo/features/task/domain/repositories/task_repository.dart';
import 'package:smart_todo/features/statistics/domain/use_cases/get_statistics_use_case.dart';

class MockTaskRepository extends Mock implements TaskRepository {}

void main() {
  late MockTaskRepository mockTaskRepository;
  late GetStatisticsUseCase getStatisticsUseCase;

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    getStatisticsUseCase = GetStatisticsUseCase(mockTaskRepository);
  });

  test('successfully computes category statistics in memory', () async {
    final start = DateTime.utc(2026, 6, 20);
    final end = DateTime.utc(2026, 6, 25);

    final task1 = Task(
      id: 1,
      title: 'Health Task Completed',
      category: TaskCategory.health,
      priority: TaskPriority.low,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      recurrenceFrequency: RecurrenceFrequency.none,
      repeatCount: 0,
      isCompleted: true,
      completedAt: DateTime.now(),
    );

    final task2 = Task(
      id: 2,
      title: 'Health Task Active',
      category: TaskCategory.health,
      priority: TaskPriority.medium,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      recurrenceFrequency: RecurrenceFrequency.none,
      repeatCount: 0,
      isCompleted: false,
    );

    final task3 = Task(
      id: 3,
      title: 'Office Task Completed',
      category: TaskCategory.office,
      priority: TaskPriority.high,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      recurrenceFrequency: RecurrenceFrequency.none,
      repeatCount: 0,
      isCompleted: true,
      completedAt: DateTime.now(),
    );

    when(
      () => mockTaskRepository.getTasksByDateRange(start, end),
    ).thenAnswer((_) async => [task1, task2, task3]);

    final stats = await getStatisticsUseCase.execute(start, end);

    final healthStats = stats.firstWhere(
      (s) => s.category == TaskCategory.health,
    );
    expect(healthStats.totalCount, 2);
    expect(healthStats.completedCount, 1);

    final officeStats = stats.firstWhere(
      (s) => s.category == TaskCategory.office,
    );
    expect(officeStats.totalCount, 1);
    expect(officeStats.completedCount, 1);

    final financeStats = stats.firstWhere(
      (s) => s.category == TaskCategory.finance,
    );
    expect(financeStats.totalCount, 0);
    expect(financeStats.completedCount, 0);
  });
}
