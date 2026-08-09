import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_todo/app/di/injection_container.dart';
import 'package:smart_todo/app/theme/app_theme.dart';
import 'package:smart_todo/features/archive/presentation/bloc/archive_bloc.dart';
import 'package:smart_todo/features/archive/presentation/widgets/archived_task_tile.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/shared/widgets/empty_state_widget.dart';

class ArchivePage extends StatelessWidget {
  const ArchivePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ArchiveBloc>()..add(LoadArchive()),
      child: const ArchiveView(),
    );
  }
}

class ArchiveView extends StatelessWidget {
  const ArchiveView({super.key});

  Map<TaskCategory, List<Task>> _groupTasksByCategory(List<Task> tasks) {
    final Map<TaskCategory, List<Task>> groups = {};
    for (final task in tasks) {
      groups.putIfAbsent(task.category, () => []).add(task);
    }
    return groups;
  }

  Color _getCategoryColor(TaskCategory category) {
    return AppTheme.categoryColors[category.name] ?? AppTheme.textSecondary;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Task Archive')),
      body: BlocBuilder<ArchiveBloc, ArchiveState>(
        builder: (context, state) {
          if (state is ArchiveInitial || state is ArchiveLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ArchiveError) {
            return Center(
              child: Text(
                state.message,
                style: TextStyle(color: AppTheme.priorityHigh),
              ),
            );
          }

          if (state is ArchiveLoaded) {
            if (state.archivedTasks.isEmpty) {
              return const EmptyStateWidget(
                icon: Icons.archive_outlined,
                title: 'Archive is empty',
              );
            }

            final grouped = _groupTasksByCategory(state.archivedTasks);

            return ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: grouped.keys.length,
              itemBuilder: (context, index) {
                final category = grouped.keys.elementAt(index);
                final categoryTasks = grouped[category]!;
                final color = _getCategoryColor(category);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Category Header
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 8.0,
                        bottom: 8.0,
                        left: 4.0,
                      ),
                      child: Text(
                        category.name.toUpperCase(),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: color,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    // Completed Tasks in Category
                    ...categoryTasks.map((task) {
                      return ArchivedTaskTile(task: task);
                    }),
                    const SizedBox(height: 12),
                  ],
                );
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
