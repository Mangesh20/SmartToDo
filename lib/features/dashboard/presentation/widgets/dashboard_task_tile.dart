import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_todo/app/theme/app_theme.dart';
import 'package:smart_todo/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';
import 'package:smart_todo/shared/widgets/category_tag.dart';
import 'package:smart_todo/shared/widgets/priority_indicator.dart';

class DashboardTaskTile extends StatelessWidget {
  final Task task;

  const DashboardTaskTile({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key('task-${task.id}'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20.0),
        decoration: BoxDecoration(
          color: AppTheme.priorityHigh.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(Icons.delete_rounded, color: Colors.white),
      ),
      onDismissed: (_) {
        context.read<DashboardBloc>().add(DeleteTaskEvent(task.id));
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 12.0),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16.0,
            vertical: 4.0,
          ),
          leading: Checkbox(
            value: task.isCompleted,
            activeColor: AppTheme.primaryViolet,
            onChanged: (_) {
              context.read<DashboardBloc>().add(
                ToggleTaskCompletionEvent(task.id, task.isCompleted),
              );
            },
          ),
          title: Text(
            task.title,
            style: TextStyle(
              color: task.isCompleted
                  ? AppTheme.textSecondary
                  : AppTheme.textPrimary,
              decoration: task.isCompleted ? TextDecoration.lineThrough : null,
              fontWeight: FontWeight.w500,
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (task.notes != null && task.notes!.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  task.notes!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
              const SizedBox(height: 6),
              Row(
                children: [
                  CategoryTag(category: task.category),
                  const SizedBox(width: 8),
                  PriorityIndicator(priority: task.priority),
                  const SizedBox(width: 12),
                  if (task.dueAt != null) ...[
                    Icon(
                      Icons.access_time_rounded,
                      size: 12,
                      color: AppTheme.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${task.dueAt!.hour.toString().padLeft(2, '0')}:${task.dueAt!.minute.toString().padLeft(2, '0')}',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
          trailing: IconButton(
            icon: Icon(
              Icons.edit_outlined,
              size: 20,
              color: AppTheme.textSecondary,
            ),
            onPressed: () async {
              await context.push('/create-task', extra: {'taskToEdit': task});
              if (context.mounted) {
                context.read<DashboardBloc>().add(const LoadDashboard());
              }
            },
          ),
        ),
      ),
    );
  }
}
