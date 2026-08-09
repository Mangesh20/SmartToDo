import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_todo/app/theme/app_theme.dart';
import 'package:smart_todo/features/archive/presentation/bloc/archive_bloc.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';

class ArchivedTaskTile extends StatelessWidget {
  final Task task;

  const ArchivedTaskTile({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8.0),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 4.0,
        ),
        title: Text(
          task.title,
          style: TextStyle(
            color: AppTheme.textSecondary,
            decoration: TextDecoration.lineThrough,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Copy As New Button
            IconButton(
              icon: Icon(
                Icons.copy_rounded,
                size: 20,
                color: AppTheme.secondaryTeal,
              ),
              tooltip: 'Copy As New',
              onPressed: () async {
                // Pre-populate create form with reset fields
                await context.push('/create-task', extra: {'taskToCopy': task});
                if (context.mounted) {
                  context.read<ArchiveBloc>().add(LoadArchive());
                }
              },
            ),
            // Delete Button
            IconButton(
              icon: Icon(
                Icons.delete_forever_rounded,
                size: 20,
                color: AppTheme.priorityHigh,
              ),
              tooltip: 'Delete Permanently',
              onPressed: () {
                context.read<ArchiveBloc>().add(DeleteArchivedTask(task.id));
              },
            ),
          ],
        ),
      ),
    );
  }
}
