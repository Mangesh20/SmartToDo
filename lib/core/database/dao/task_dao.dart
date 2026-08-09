import 'package:drift/drift.dart';
import 'package:smart_todo/core/database/tables/tasks_table.dart';
import 'package:smart_todo/core/database/app_database.dart';
part 'task_dao.g.dart'; // 👈 Let it generate its own file

/// This is the Data Access Object (DAO) for the Tasks table. It provides methods to interact with the database.
@DriftAccessor(tables: [Tasks])
class TaskDao extends DatabaseAccessor<AppDatabase> with _$TaskDaoMixin {
  TaskDao(super.attachedDatabase);

  /// Insert a new task into the database
  Future<int> insertTask(TasksCompanion task) async {
    return into(tasks).insert(task);
  }

  /// Update an existing task in the database
  Future<bool> updateTask(Task task) async {
    return update(tasks).replace(task);
  }

  /// Delete a task by its ID
  Future<int> deleteTask(int taskId) async {
    return (delete(tasks)..where((t) => t.id.equals(taskId))).go();
  }

  /// Get a task by its ID
  Future<Task?> getTaskById(int taskId) async {
    return (select(tasks)..where((t) => t.id.equals(taskId))).getSingleOrNull();
  }

  /// Get all tasks from the database
  Future<List<Task>> getAllTasks() async {
    return select(tasks).get();
  }

  /// Get tasks due between [start] (inclusive) and [end] (exclusive).
  Future<List<Task>> getTasksByDateRange(DateTime start, DateTime end) async {
    return (select(tasks)..where(
          (t) =>
              (t.dueAt.isBiggerOrEqualValue(start) &
               t.dueAt.isSmallerThanValue(end)) | 
              t.dueAt.isNull(),
        ))
        .get();
  }

  /// Get archived tasks (completed tasks).
  Future<List<Task>> getArchivedTasks() async {
    return (select(tasks)..where((t) => t.isCompleted.equals(true))).get();
  }
}
