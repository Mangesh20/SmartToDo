import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_todo/app/theme/app_theme.dart';
import 'package:smart_todo/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:smart_todo/features/task/domain/enums/dashboard_sort_option.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';

class SortFilterSheet extends StatelessWidget {
  final DashboardBloc bloc;

  const SortFilterSheet({super.key, required this.bloc});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: bloc,
      child: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          if (state is! DashboardLoaded) return const SizedBox.shrink();

          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Sort & Filter Options',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 16),
                // Sorting Option
                Text(
                  'Sort By',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<DashboardSortOption>(
                  initialValue: state.sortOption,
                  dropdownColor: AppTheme.cardBg,
                  items: DashboardSortOption.values.map((opt) {
                    return DropdownMenuItem(
                      value: opt,
                      child: Text(opt.name.toUpperCase()),
                    );
                  }).toList(),
                  onChanged: (opt) {
                    if (opt != null) {
                      context.read<DashboardBloc>().add(ApplySort(opt));
                    }
                  },
                ),
                const SizedBox(height: 16),
                // Filtering Option
                Text(
                  'Category Filter',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<TaskCategory?>(
                  initialValue: state.categoryFilter,
                  dropdownColor: AppTheme.cardBg,
                  decoration: const InputDecoration(
                    hintText: 'All Categories',
                  ),
                  items: [
                    const DropdownMenuItem(
                      value: null,
                      child: Text('All Categories'),
                    ),
                    ...TaskCategory.values.map((cat) {
                      return DropdownMenuItem(
                        value: cat,
                        child: Text(cat.name.toUpperCase()),
                      );
                    }),
                  ],
                  onChanged: (cat) {
                    context.read<DashboardBloc>().add(
                      ApplyFilter(
                        category: cat,
                        priority: state.priorityFilter,
                        isCompleted: state.isCompletedFilter,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }
}
