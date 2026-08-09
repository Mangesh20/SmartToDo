import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';
import 'package:smart_todo/features/task/domain/repositories/task_repository.dart';
import 'package:smart_todo/features/task/domain/use_cases/get_tasks_by_date_range_use_case.dart';

class MockTaskRepository extends Mock implements TaskRepository {}

void main() {
  late MockTaskRepository mockTaskRepository;
  late GetTasksByDateRangeUseCase dateRangeUseCase;

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    dateRangeUseCase = GetTasksByDateRangeUseCase(mockTaskRepository);
  });

  test('successfully fetches range-bound tasks from repository', () async {
    final start = DateTime.utc(2026, 6, 20);
    final end = DateTime.utc(2026, 6, 25);
    final List<Task> dummyTasks = [];

    when(
      () => mockTaskRepository.getTasksByDateRange(start, end),
    ).thenAnswer((_) async => dummyTasks);

    final results = await dateRangeUseCase.execute(start, end);

    expect(results, equals(dummyTasks));
    verify(() => mockTaskRepository.getTasksByDateRange(start, end)).called(1);
  });
}
