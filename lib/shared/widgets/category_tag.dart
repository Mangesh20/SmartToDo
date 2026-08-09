import 'package:flutter/material.dart';
import 'package:smart_todo/app/theme/app_theme.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';

class CategoryTag extends StatelessWidget {
  final TaskCategory category;

  const CategoryTag({super.key, required this.category});

  Color _getCategoryColor(TaskCategory category) {
    return AppTheme.categoryColors[category.name] ?? AppTheme.textSecondary;
  }

  @override
  Widget build(BuildContext context) {
    final catColor = _getCategoryColor(category);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: catColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        category.name.toUpperCase(),
        style: TextStyle(
          color: catColor,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
