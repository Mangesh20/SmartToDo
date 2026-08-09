import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_todo/app/di/injection_container.dart';
import 'package:smart_todo/app/theme/app_theme.dart';
import 'package:smart_todo/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:smart_todo/features/dashboard/presentation/widgets/dashboard_task_tile.dart';
import 'package:smart_todo/features/dashboard/presentation/widgets/date_navigation.dart';
import 'package:smart_todo/features/dashboard/presentation/widgets/sort_filter_sheet.dart';
import 'package:smart_todo/features/dashboard/presentation/widgets/statistics_panel.dart';
import 'package:smart_todo/shared/widgets/empty_state_widget.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<DashboardBloc>()..add(const LoadDashboard()),
      child: const DashboardView(),
    );
  }
}

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  void _showSortFilterSheet(BuildContext context) {
    final bloc = context.read<DashboardBloc>();

    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.cardBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SortFilterSheet(bloc: bloc),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Smart Todo'),
        leading: IconButton(
          icon: Icon(Icons.tune_rounded),
          onPressed: () => _showSortFilterSheet(context),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.archive_outlined),
            onPressed: () => context.push('/archive'),
          ),
          IconButton(
            icon: Icon(Icons.add_rounded, size: 28),
            onPressed: () async {
              await context.push('/create-task');
              if (context.mounted) {
                context.read<DashboardBloc>().add(const LoadDashboard());
              }
            },
          ),
        ],
      ),
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          if (state is DashboardInitial || state is DashboardLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is DashboardError) {
            return Center(
              child: Text(
                state.message,
                style: TextStyle(color: AppTheme.priorityHigh),
              ),
            );
          }

          if (state is DashboardLoaded) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DateNavigation(
                  viewMode: state.viewMode,
                  focusedDate: state.focusedDate,
                ),
                StatisticsPanel(statistics: state.statistics),
                Expanded(
                  child: state.filteredTasks.isEmpty
                      ? const EmptyStateWidget(
                          icon: Icons.checklist_rtl_rounded,
                          title: 'All clean! No tasks found.',
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                            vertical: 8.0,
                          ),
                          itemCount: state.filteredTasks.length,
                          itemBuilder: (context, index) {
                            final task = state.filteredTasks[index];
                            return DashboardTaskTile(task: task);
                          },
                        ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
