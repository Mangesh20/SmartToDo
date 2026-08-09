import 'package:drift/drift.dart' as drift hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:test/test.dart';
import 'package:smart_todo/core/database/app_database.dart';
import 'package:smart_todo/core/database/dao/task_dao.dart';

void main() {
  late AppDatabase database;
  late TaskDao taskDao;

  setUp(() {
    database = AppDatabase.test(NativeDatabase.memory());
    taskDao = TaskDao(database);
  });

  tearDown(() async {
    await database.close();
  });

  group('TaskDao', () {
    test('inserts a task successfully', () async {
      final taskId = await taskDao.insertTask(
        TasksCompanion.insert(
          title: 'Test task',
          notes: const drift.Value('Insert test'),
          dueAt: drift.Value(DateTime.utc(2026, 6, 30, 12, 0)),
          category: 0,
          priority: 1,
        ),
      );

      final savedTask = await taskDao.getTaskById(taskId);

      expect(taskId, greaterThan(0));
      expect(savedTask, isNotNull);
      expect(savedTask!.title, 'Test task');
      expect(savedTask.notes, 'Insert test');
      expect(savedTask.priority, 1);
      expect(savedTask.isCompleted, isFalse);
      expect(savedTask.dueAt?.toUtc(), DateTime.utc(2026, 6, 30, 12, 0));
    });

    test('updates a task successfully', () async {
      final taskId = await taskDao.insertTask(
        TasksCompanion.insert(
          title: 'Original title',
          category: 0,
          priority: 2,
        ),
      );

      final originalTask = await taskDao.getTaskById(taskId);
      expect(originalTask, isNotNull);

      final updatedTask = originalTask!.copyWith(
        title: 'Updated title',
        isCompleted: true,
        updatedAt: DateTime.utc(2026, 7, 1, 10, 0),
      );

      final updated = await taskDao.updateTask(updatedTask);
      final fetched = await taskDao.getTaskById(taskId);

      expect(updated, isTrue);
      expect(fetched, isNotNull);
      expect(fetched!.title, 'Updated title');
      expect(fetched.isCompleted, isTrue);
      expect(fetched.updatedAt.toUtc(), DateTime.utc(2026, 7, 1, 10, 0));
    });

    test('deletes a task successfully', () async {
      final taskId = await taskDao.insertTask(
        TasksCompanion.insert(title: 'Delete test', category: 0, priority: 2),
      );

      final deletedRows = await taskDao.deleteTask(taskId);
      final deletedTask = await taskDao.getTaskById(taskId);

      expect(deletedRows, 1);
      expect(deletedTask, isNull);
    });

    test('returns tasks within a due date range', () async {
      final rangeStart = DateTime.utc(2026, 6, 20);
      final rangeEnd = DateTime.utc(2026, 6, 25);

      await taskDao.insertTask(
        TasksCompanion.insert(
          title: 'Outside before',
          dueAt: drift.Value(DateTime.utc(2026, 6, 19, 23, 59)),
          category: 0,
          priority: 1,
        ),
      );
      await taskDao.insertTask(
        TasksCompanion.insert(
          title: 'Inside range',
          dueAt: drift.Value(DateTime.utc(2026, 6, 22, 8, 0)),
          category: 0,
          priority: 2,
        ),
      );
      await taskDao.insertTask(
        TasksCompanion.insert(
          title: 'Outside after',
          dueAt: drift.Value(DateTime.utc(2026, 6, 25, 0, 0)),
          category: 0,
          priority: 2,
        ),
      );

      final tasks = await taskDao.getTasksByDateRange(rangeStart, rangeEnd);

      expect(tasks.length, 1);
      expect(tasks.single.title, 'Inside range');
      expect(tasks.single.dueAt?.toUtc(), DateTime.utc(2026, 6, 22, 8, 0));
    });

    test('returns archived tasks only', () async {
      await taskDao.insertTask(
        TasksCompanion.insert(
          title: 'Incomplete task',
          category: 0,
          priority: 1,
        ),
      );

      final completedTaskId = await taskDao.insertTask(
        TasksCompanion.insert(
          title: 'Completed task',
          category: 0,
          priority: 2,
          isCompleted: drift.Value(true),
        ),
      );

      final archivedTasks = await taskDao.getArchivedTasks();

      expect(archivedTasks.length, 1);
      expect(archivedTasks.single.id, completedTaskId);
      expect(archivedTasks.single.isCompleted, isTrue);
      expect(archivedTasks.single.title, 'Completed task');
    });
  });
}
