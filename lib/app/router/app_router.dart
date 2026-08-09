import 'package:go_router/go_router.dart';
import 'package:smart_todo/features/archive/presentation/pages/archive_page.dart';
import 'package:smart_todo/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart' as entity;
import 'package:smart_todo/features/task/presentation/pages/task_form_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const DashboardPage()),
    GoRoute(
      path: '/create-task',
      builder: (context, state) {
        final params = state.extra as Map<String, dynamic>?;
        final taskToEdit = params?['taskToEdit'] as entity.Task?;
        final taskToCopy = params?['taskToCopy'] as entity.Task?;
        return TaskFormPage(taskToEdit: taskToEdit, taskToCopy: taskToCopy);
      },
    ),
    GoRoute(path: '/archive', builder: (context, state) => const ArchivePage()),
  ],
);
