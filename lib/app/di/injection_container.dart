import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_it/get_it.dart';
import 'package:smart_todo/core/database/app_database.dart';
import 'package:smart_todo/core/database/dao/task_dao.dart';
import 'package:smart_todo/features/statistics/domain/use_cases/get_statistics_use_case.dart';
import 'package:smart_todo/features/task/data/repositories/native_ai_repository.dart';
import 'package:smart_todo/features/task/data/repositories/notification_repository_impl.dart';
import 'package:smart_todo/features/task/data/repositories/task_repository_impl.dart';
import 'package:smart_todo/features/task/domain/repositories/ai_repository.dart';
import 'package:smart_todo/features/task/domain/repositories/notification_repository.dart';
import 'package:smart_todo/features/task/domain/repositories/task_repository.dart';
import 'package:smart_todo/features/task/domain/use_cases/complete_task_use_case.dart';
import 'package:smart_todo/features/task/domain/use_cases/copy_task_use_case.dart';
import 'package:smart_todo/features/task/domain/use_cases/create_task_use_case.dart';
import 'package:smart_todo/features/task/domain/use_cases/delete_task_use_case.dart';
import 'package:smart_todo/features/task/domain/use_cases/get_tasks_by_date_range_use_case.dart';
import 'package:smart_todo/features/task/domain/use_cases/suggest_category_use_case.dart';
import 'package:smart_todo/features/task/domain/use_cases/suggest_priority_use_case.dart';
import 'package:smart_todo/features/task/domain/use_cases/update_task_use_case.dart';

import 'package:smart_todo/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:smart_todo/features/task/presentation/bloc/task_form_bloc.dart';

import 'package:smart_todo/features/archive/presentation/bloc/archive_bloc.dart';
import 'package:smart_todo/features/task/domain/use_cases/get_archived_tasks_use_case.dart';

final GetIt sl = GetIt.instance;

Future<void> init() async {
  // Blocs are registered as factories so they get created fresh when a screen is opened
  sl.registerFactory(
    () => DashboardBloc(
      getTasksByDateRange: sl(),
      getStatistics: sl(),
      completeTask: sl(),
      deleteTask: sl(),
    ),
  );
  sl.registerFactory(
    () => TaskFormBloc(
      createTaskUseCase: sl(),
      updateTaskUseCase: sl(),
      suggestCategoryUseCase: sl(),
      suggestPriorityUseCase: sl(),
    ),
  );

  sl.registerFactory(
    () => ArchiveBloc(getArchivedTasksUseCase: sl(), deleteTaskUseCase: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => CreateTaskUseCase(sl()));
  sl.registerLazySingleton(() => UpdateTaskUseCase(sl()));
  sl.registerLazySingleton(
    () => DeleteTaskUseCase(taskRepository: sl(), notificationRepository: sl()),
  );
  sl.registerLazySingleton(() => CompleteTaskUseCase(sl()));
  sl.registerLazySingleton(() => CopyTaskUseCase(sl()));
  sl.registerLazySingleton(() => GetTasksByDateRangeUseCase(sl()));
  sl.registerLazySingleton(() => GetStatisticsUseCase(sl()));
  sl.registerLazySingleton(() => SuggestCategoryUseCase(sl()));
  sl.registerLazySingleton(() => SuggestPriorityUseCase(sl()));
  sl.registerLazySingleton(() => GetArchivedTasksUseCase(sl()));

  // Repositories
  sl.registerLazySingleton<TaskRepository>(() => TaskRepositoryImpl(sl()));
  sl.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<AIRepository>(() => NativeAIRepository());

  // Database / DAOs
  final dbClient = AppDatabase();
  sl.registerLazySingleton<AppDatabase>(() => dbClient);
  sl.registerLazySingleton<TaskDao>(() => TaskDao(dbClient));

  // External Plugins
  sl.registerLazySingleton<FlutterLocalNotificationsPlugin>(
    () => FlutterLocalNotificationsPlugin(),
  );
}
