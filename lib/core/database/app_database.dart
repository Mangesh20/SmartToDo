import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:smart_todo/core/database/tables/tasks_table.dart';
import 'package:smart_todo/core/database/dao/task_dao.dart';

// 👇 Generated parts MUST come last
part 'app_database.g.dart';

@DriftDatabase(tables: [Tasks], daos: [TaskDao])
class AppDatabase extends _$AppDatabase {
  // Singleton instance
  static final AppDatabase _instance = AppDatabase._internal();

  // Factory constructor to return the singleton instance
  factory AppDatabase() {
    return _instance;
  }

  /// Internal constructor used for tests and custom executors.
  AppDatabase.test(super.executor);

  // Private constructor for singleton pattern
  AppDatabase._internal() : super(_openConnection());

  // Override the schemaVersion getter to specify the database version
  @override
  int get schemaVersion => 1;

  // Open a connection to the database using LazyDatabase
  static LazyDatabase _openConnection() {
    return LazyDatabase(() async {
      // Get the application documents directory to store the database file
      final directory = await getApplicationDocumentsDirectory();
      // Create a file for the database in the documents directory
      final file = File(join(directory.path, 'smart_todo.db'));
      // Return a NativeDatabase instance that uses the created file
      return NativeDatabase(file);
    });
  }
}
