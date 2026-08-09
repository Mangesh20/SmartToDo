import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_todo/core/database/app_database.dart';
import 'package:smart_todo/core/database/dao/task_dao.dart';
import 'package:smart_todo/features/task/data/repositories/task_repository_impl.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart' as entity;
import 'package:smart_todo/features/task/domain/enums/recurrence_frequency.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';

void main() {
  late AppDatabase database;
  late TaskDao taskDao;
  late TaskRepositoryImpl repository;

  setUp(() {
    database = AppDatabase.test(NativeDatabase.memory());
    taskDao = TaskDao(database);
    repository = TaskRepositoryImpl(taskDao);
  });

  tearDown(() async {
    await database.close();
  });

  group('TaskRepositoryImpl Tests', () {
    final taskEntity = entity.Task(
      id: 0,
      title: 'Repository Task',
      notes: 'Notes text',
      category: TaskCategory.health,
      priority: TaskPriority.high,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      dueAt: DateTime(2026, 6, 30, 12, 0),
      isCompleted: false,
      recurrenceFrequency: RecurrenceFrequency.none,
      repeatCount: 0,
    );

    test('createTask saves and returns task with correct mappings', () async {
      final result = await repository.createTask(taskEntity);

      expect(result.id, greaterThan(0));
      expect(result.title, 'Repository Task');
      expect(result.notes, 'Notes text');
      expect(result.category, TaskCategory.health);
      expect(result.priority, TaskPriority.high);
      expect(result.isCompleted, isFalse);
    });

    test(
      'createTasks executes multiple insertions in transaction batch',
      () async {
        final tasks = [
          taskEntity,
          taskEntity.copyWith(title: 'Repository Task 2'),
        ];

        final results = await repository.createTasks(tasks);

        expect(results.length, 2);
        expect(results[0].id, greaterThan(0));
        expect(results[1].id, greaterThan(results[0].id));
        expect(results[0].title, 'Repository Task');
        expect(results[1].title, 'Repository Task 2');
      },
    );

    test('deleteTask removes task from SQLite database', () async {
      final created = await repository.createTask(taskEntity);
      final fetchedBefore = await repository.getTaskById(created.id);
      expect(fetchedBefore, isNotNull);

      await repository.deleteTask(created.id);

      final fetchedAfter = await repository.getTaskById(created.id);
      expect(fetchedAfter, isNull);
    });

    test('getTasksByDateRange returns matching date due ranges', () async {
      await repository.createTask(
        taskEntity.copyWith(
          title: 'Task A',
          dueAt: DateTime(2026, 6, 22, 10, 0),
        ),
      );
      await repository.createTask(
        taskEntity.copyWith(
          title: 'Task B',
          dueAt: DateTime(2026, 6, 25, 10, 0),
        ),
      );

      final fetched = await repository.getTasksByDateRange(
        DateTime(2026, 6, 21),
        DateTime(2026, 6, 23),
      );

      expect(fetched.length, 1);
      expect(fetched[0].title, 'Task A');
    });

    test('getArchivedTasks returns completed tasks list', () async {
      final t1 = await repository.createTask(taskEntity);
      await repository.updateTask(
        t1.copyWith(isCompleted: true, completedAt: DateTime.now()),
      );

      final archived = await repository.getArchivedTasks();

      expect(archived.length, 1);
      expect(archived[0].id, t1.id);
    });
  });
}
