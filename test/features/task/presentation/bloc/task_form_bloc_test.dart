import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smart_todo/features/task/domain/enums/recurrence_frequency.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';
import 'package:smart_todo/features/task/domain/use_cases/create_task_use_case.dart';
import 'package:smart_todo/features/task/domain/use_cases/update_task_use_case.dart';
import 'package:smart_todo/features/task/domain/use_cases/suggest_category_use_case.dart';
import 'package:smart_todo/features/task/domain/use_cases/suggest_priority_use_case.dart';
import 'package:smart_todo/features/task/presentation/bloc/task_form_bloc.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';

class MockCreateTaskUseCase extends Mock implements CreateTaskUseCase {}

class MockUpdateTaskUseCase extends Mock implements UpdateTaskUseCase {}

class MockSuggestCategoryUseCase extends Mock
    implements SuggestCategoryUseCase {}

class MockSuggestPriorityUseCase extends Mock
    implements SuggestPriorityUseCase {}

class FakeTask extends Fake implements Task {}

void main() {
  late MockCreateTaskUseCase mockCreateUseCase;
  late MockUpdateTaskUseCase mockUpdateUseCase;
  late MockSuggestCategoryUseCase mockSuggestCategoryUseCase;
  late MockSuggestPriorityUseCase mockSuggestPriorityUseCase;
  late TaskFormBloc bloc;

  setUpAll(() {
    registerFallbackValue(TaskCategory.other);
    registerFallbackValue(TaskPriority.medium);
    registerFallbackValue(RecurrenceFrequency.none);
    registerFallbackValue(FakeTask());
  });

  setUp(() {
    mockCreateUseCase = MockCreateTaskUseCase();
    mockUpdateUseCase = MockUpdateTaskUseCase();
    mockSuggestCategoryUseCase = MockSuggestCategoryUseCase();
    mockSuggestPriorityUseCase = MockSuggestPriorityUseCase();

    bloc = TaskFormBloc(
      createTaskUseCase: mockCreateUseCase,
      updateTaskUseCase: mockUpdateUseCase,
      suggestCategoryUseCase: mockSuggestCategoryUseCase,
      suggestPriorityUseCase: mockSuggestPriorityUseCase,
    );
  });

  tearDown(() {
    bloc.close();
  });

  group('TaskFormBloc Tests', () {
    test('initial state is TaskFormInitial', () {
      expect(bloc.state, equals(TaskFormInitial()));
    });

    test(
      'SubmitTaskForm in Create Mode calls CreateTaskUseCase and emits success',
      () async {
        when(
          () => mockCreateUseCase.execute(
            title: any(named: 'title'),
            notes: any(named: 'notes'),
            category: any(named: 'category'),
            priority: any(named: 'priority'),
            dueAt: any(named: 'dueAt'),
            reminderAt: any(named: 'reminderAt'),
            recurrenceFrequency: any(named: 'recurrenceFrequency'),
            repeatCount: any(named: 'repeatCount'),
          ),
        ).thenAnswer((_) async => {});

        final expectation = expectLater(
          bloc.stream,
          emitsInOrder([TaskFormSubmitting(), TaskFormSuccess()]),
        );

        bloc.add(
          const SubmitTaskForm(
            title: 'Form Task',
            category: TaskCategory.other,
            priority: TaskPriority.medium,
            isEditMode: false,
          ),
        );

        await expectation;
      },
    );

    test(
      'SubmitTaskForm in Edit Mode calls UpdateTaskUseCase and emits success',
      () async {
        when(
          () => mockUpdateUseCase.execute(any()),
        ).thenAnswer((_) async => {});

        final expectation = expectLater(
          bloc.stream,
          emitsInOrder([TaskFormSubmitting(), TaskFormSuccess()]),
        );

        bloc.add(
          const SubmitTaskForm(
            taskId: 10,
            title: 'Edited Task',
            category: TaskCategory.family,
            priority: TaskPriority.high,
            isEditMode: true,
          ),
        );

        await expectation;

        verify(() => mockUpdateUseCase.execute(any())).called(1);
      },
    );

    test(
      'RequestAISuggestions fetches category and priority suggestions and yields suggestions state',
      () async {
        when(
          () => mockSuggestCategoryUseCase.execute(any(), any()),
        ).thenAnswer((_) async => TaskCategory.office);
        when(
          () => mockSuggestPriorityUseCase.execute(any(), any()),
        ).thenAnswer((_) async => TaskPriority.high);

        final expectation = expectLater(
          bloc.stream,
          emitsInOrder([
            const AISuggestionsLoaded(
              category: TaskCategory.office,
              priority: TaskPriority.high,
            ),
          ]),
        );

        bloc.add(const RequestAISuggestions(title: 'Urgent meeting report'));

        await expectation;
      },
    );
  });
}
