import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smart_todo/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:smart_todo/features/statistics/domain/entities/category_statistic.dart';
import 'package:smart_todo/features/statistics/domain/use_cases/get_statistics_use_case.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';
import 'package:smart_todo/features/task/domain/enums/dashboard_view_mode.dart';
import 'package:smart_todo/features/task/domain/enums/recurrence_frequency.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';
import 'package:smart_todo/features/task/domain/use_cases/complete_task_use_case.dart';
import 'package:smart_todo/features/task/domain/use_cases/delete_task_use_case.dart';
import 'package:smart_todo/features/task/domain/use_cases/get_tasks_by_date_range_use_case.dart';

class MockGetTasksByDateRangeUseCase extends Mock
    implements GetTasksByDateRangeUseCase {}

class MockGetStatisticsUseCase extends Mock implements GetStatisticsUseCase {}

class MockCompleteTaskUseCase extends Mock implements CompleteTaskUseCase {}

class MockDeleteTaskUseCase extends Mock implements DeleteTaskUseCase {}

void main() {
  late MockGetTasksByDateRangeUseCase mockGetTasksByDateRange;
  late MockGetStatisticsUseCase mockGetStatistics;
  late MockCompleteTaskUseCase mockCompleteTask;
  late MockDeleteTaskUseCase mockDeleteTask;
  late DashboardBloc bloc;

  setUp(() {
    mockGetTasksByDateRange = MockGetTasksByDateRangeUseCase();
    mockGetStatistics = MockGetStatisticsUseCase();
    mockCompleteTask = MockCompleteTaskUseCase();
    mockDeleteTask = MockDeleteTaskUseCase();

    bloc = DashboardBloc(
      getTasksByDateRange: mockGetTasksByDateRange,
      getStatistics: mockGetStatistics,
      completeTask: mockCompleteTask,
      deleteTask: mockDeleteTask,
    );
  });

  tearDown(() {
    bloc.close();
  });

  final task = Task(
    id: 1,
    title: 'Test task',
    category: TaskCategory.health,
    priority: TaskPriority.high,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
    isCompleted: false,
    recurrenceFrequency: RecurrenceFrequency.none,
    repeatCount: 0,
  );

  group('DashboardBloc Tests', () {
    test('initial state is DashboardInitial', () {
      expect(bloc.state, equals(DashboardInitial()));
    });

    test(
      'LoadDashboard fetches tasks and stats and yields DashboardLoaded',
      () async {
        when(
          () => mockGetTasksByDateRange.execute(any(), any()),
        ).thenAnswer((_) async => [task]);
        when(() => mockGetStatistics.execute(any(), any())).thenAnswer(
          (_) async => [
            const CategoryStatistics(
              category: TaskCategory.health,
              completedCount: 0,
              totalCount: 1,
            ),
          ],
        );

        final expectation = expectLater(
          bloc.stream,
          emitsInOrder([
            DashboardLoading(),
            isA<DashboardLoaded>()
                .having((s) => s.allTasks.length, 'allTasks', 1)
                .having((s) => s.filteredTasks.length, 'filteredTasks', 1)
                .having((s) => s.statistics.length, 'statistics', 1)
                .having((s) => s.viewMode, 'viewMode', DashboardViewMode.day),
          ]),
        );

        bloc.add(const LoadDashboard());

        await expectation;
      },
    );

    test(
      'ToggleTaskCompletionEvent calls complete usecase and reloads data',
      () async {
        // Configure mock setup to return non-completed, then completed task
        int callCount = 0;
        when(() => mockGetTasksByDateRange.execute(any(), any())).thenAnswer((
          _,
        ) async {
          if (callCount == 0) {
            callCount++;
            return [task];
          } else {
            return [task.copyWith(isCompleted: true)];
          }
        });
        when(
          () => mockGetStatistics.execute(any(), any()),
        ).thenAnswer((_) async => []);
        when(
          () => mockCompleteTask.execute(any(), any()),
        ).thenAnswer((_) async => {});

        // Set initial loaded state first
        final loadExpectation = expectLater(
          bloc.stream,
          emitsInOrder([DashboardLoading(), isA<DashboardLoaded>()]),
        );
        bloc.add(const LoadDashboard());
        await loadExpectation;

        // Add Toggle Event and check expectations
        final toggleExpectation = expectLater(
          bloc.stream,
          emitsInOrder([isA<DashboardLoaded>()]),
        );
        bloc.add(const ToggleTaskCompletionEvent(1, false));
        await toggleExpectation;

        verify(() => mockCompleteTask.execute(1, true)).called(1);
      },
    );
  });
}
