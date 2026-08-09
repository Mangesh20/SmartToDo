import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smart_todo/features/task/domain/repositories/notification_repository.dart';
import 'package:smart_todo/features/task/domain/repositories/task_repository.dart';
import 'package:smart_todo/features/task/domain/use_cases/delete_task_use_case.dart';

class MockTaskRepository extends Mock implements TaskRepository {}

class MockNotificationRepository extends Mock
    implements NotificationRepository {}

void main() {
  late MockTaskRepository mockTaskRepository;
  late MockNotificationRepository mockNotificationRepository;
  late DeleteTaskUseCase deleteUseCase;

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    mockNotificationRepository = MockNotificationRepository();
    deleteUseCase = DeleteTaskUseCase(
      taskRepository: mockTaskRepository,
      notificationRepository: mockNotificationRepository,
    );
  });

  test('successfully deletes task and cancels reminders', () async {
    when(() => mockTaskRepository.deleteTask(any())).thenAnswer((_) async => 1);
    when(
      () => mockNotificationRepository.cancelReminder(any()),
    ).thenAnswer((_) async {});

    await deleteUseCase.execute(123);

    verify(() => mockTaskRepository.deleteTask(123)).called(1);
    verify(() => mockNotificationRepository.cancelReminder(123)).called(1);
  });
}
