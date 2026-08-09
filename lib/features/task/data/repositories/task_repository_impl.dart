import 'package:smart_todo/core/database/app_database.dart' as db;
import 'package:smart_todo/core/database/dao/task_dao.dart';
import 'package:smart_todo/features/task/data/mappers/task_mapper.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart' as entity;
import 'package:smart_todo/features/task/domain/repositories/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskDao taskDao;

  TaskRepositoryImpl(this.taskDao);

  @override
  Future<entity.Task> createTask(entity.Task task) async {
    final companion = TaskMapper.toCompanion(task);
    final id = await taskDao.insertTask(companion);
    final created = await taskDao.getTaskById(id);
    if (created == null) {
      throw Exception('Failed to retrieve created task with id $id');
    }
    return TaskMapper.toEntity(created);
  }

  @override
  Future<List<entity.Task>> createTasks(List<entity.Task> tasks) async {
    final List<entity.Task> createdTasks = [];
    // Wrap in batch/transaction via the attached database
    await taskDao.attachedDatabase.transaction(() async {
      for (final task in tasks) {
        final companion = TaskMapper.toCompanion(task);
        final id = await taskDao.insertTask(companion);
        final created = await taskDao.getTaskById(id);
        if (created != null) {
          createdTasks.add(TaskMapper.toEntity(created));
        }
      }
    });
    return createdTasks;
  }

  @override
  Future<void> deleteTask(int id) async {
    await taskDao.deleteTask(id);
  }

  @override
  Future<List<entity.Task>> getArchivedTasks() async {
    final dbTasks = await taskDao.getArchivedTasks();
    return dbTasks.map(TaskMapper.toEntity).toList();
  }

  @override
  Future<entity.Task?> getTaskById(int id) async {
    final dbTask = await taskDao.getTaskById(id);
    if (dbTask == null) return null;
    return TaskMapper.toEntity(dbTask);
  }

  @override
  Future<List<entity.Task>> getTasksByDateRange(
    DateTime start,
    DateTime end,
  ) async {
    final dbTasks = await taskDao.getTasksByDateRange(start, end);
    return dbTasks.map(TaskMapper.toEntity).toList();
  }

  @override
  Future<void> updateTask(entity.Task task) async {
    // Convert companion back to row since Drift replace requires row object
    final row = db.Task(
      id: task.id,
      seriesId: task.seriesId,
      title: task.title,
      notes: task.notes,
      category: task.category.index,
      priority: task.priority.index,
      createdAt: task.createdAt,
      updatedAt: DateTime.now(), // update timestamp
      dueAt: task.dueAt,
      reminderAt: task.reminderAt,
      isCompleted: task.isCompleted,
      completedAt: task.completedAt,
    );
    await taskDao.updateTask(row);
  }
}
