import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_todo/app/theme/app_theme.dart';
import 'package:smart_todo/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:smart_todo/features/task/domain/enums/dashboard_view_mode.dart';

class DateNavigation extends StatelessWidget {
  final DashboardViewMode viewMode;
  final DateTime focusedDate;

  const DateNavigation({
    super.key,
    required this.viewMode,
    required this.focusedDate,
  });

  static const List<String> monthNames = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  String _formatDateRange(DateTime date, DashboardViewMode mode) {
    final month = monthNames[date.month - 1];
    switch (mode) {
      case DashboardViewMode.day:
        return '${date.day} $month ${date.year}';
      case DashboardViewMode.week:
        final weekdayOffset = date.weekday - 1;
        final start = date.subtract(Duration(days: weekdayOffset));
        final end = start.add(const Duration(days: 6));
        final startMonth = monthNames[start.month - 1];
        final endMonth = monthNames[end.month - 1];
        if (start.year == end.year) {
          return '${start.day} $startMonth - ${end.day} $endMonth ${start.year}';
        } else {
          return '${start.day} $startMonth ${start.year} - ${end.day} $endMonth ${end.year}';
        }
      case DashboardViewMode.month:
        return '$month ${date.year}';
    }
  }

  Widget _buildViewModeButton(
    BuildContext context,
    String label,
    DashboardViewMode mode,
    DashboardViewMode currentMode,
  ) {
    final isSelected = mode == currentMode;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) =>
          context.read<DashboardBloc>().add(ChangeViewMode(mode)),
      selectedColor: AppTheme.primaryViolet.withValues(alpha: 0.2),
      checkmarkColor: AppTheme.primaryViolet,
      labelStyle: TextStyle(
        color: isSelected ? AppTheme.primaryViolet : AppTheme.textSecondary,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        children: [
          // Segmented Control View Mode
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildViewModeButton(context, 'Day', DashboardViewMode.day, viewMode),
              const SizedBox(width: 8),
              _buildViewModeButton(context, 'Week', DashboardViewMode.week, viewMode),
              const SizedBox(width: 8),
              _buildViewModeButton(context, 'Month', DashboardViewMode.month, viewMode),
            ],
          ),
          const SizedBox(height: 12),
          // Arrows and Formatted Range Text
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: Icon(Icons.chevron_left_rounded),
                onPressed: () =>
                    context.read<DashboardBloc>().add(const PreviousRange()),
              ),
              Text(
                _formatDateRange(focusedDate, viewMode),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
              IconButton(
                icon: Icon(Icons.chevron_right_rounded),
                onPressed: () =>
                    context.read<DashboardBloc>().add(const NextRange()),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
