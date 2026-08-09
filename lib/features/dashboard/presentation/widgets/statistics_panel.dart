import 'package:flutter/material.dart';
import 'package:smart_todo/app/theme/app_theme.dart';
import 'package:smart_todo/features/statistics/domain/entities/category_statistic.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';

class StatisticsPanel extends StatelessWidget {
  final List<CategoryStatistics> statistics;

  const StatisticsPanel({super.key, required this.statistics});

  IconData _getCategoryIcon(TaskCategory category) {
    switch (category) {
      case TaskCategory.health:
        return Icons.favorite_rounded;
      case TaskCategory.office:
        return Icons.work_rounded;
      case TaskCategory.finance:
        return Icons.account_balance_wallet_rounded;
      case TaskCategory.family:
        return Icons.people_rounded;
      case TaskCategory.personalDevelopment:
        return Icons.menu_book_rounded;
      case TaskCategory.household:
        return Icons.home_repair_service_rounded;
      case TaskCategory.other:
        return Icons.label_rounded;
    }
  }

  Color _getCategoryColor(TaskCategory category) {
    return AppTheme.categoryColors[category.name] ?? AppTheme.textSecondary;
  }

  @override
  Widget build(BuildContext context) {
    if (statistics.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        itemCount: statistics.length,
        itemBuilder: (context, index) {
          final stat = statistics[index];
          final color = _getCategoryColor(stat.category);
          final progress = stat.totalCount == 0
              ? 0.0
              : stat.completedCount / stat.totalCount;

          return Card(
            margin: const EdgeInsets.only(right: 12.0, bottom: 8.0, top: 4.0),
            child: Container(
              width: 140,
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(
                        _getCategoryIcon(stat.category),
                        color: color,
                        size: 18,
                      ),
                      Text(
                        '${stat.completedCount}/${stat.totalCount}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    stat.category.name.toUpperCase(),
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: color,
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: LinearProgressIndicator(
                      value: progress,
                      color: color,
                      backgroundColor: color.withValues(alpha: 0.15),
                      minHeight: 4,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
