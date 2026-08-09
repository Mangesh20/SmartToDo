import 'package:flutter/material.dart';
import 'package:smart_todo/app/theme/app_theme.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';

class CategorySelector extends StatelessWidget {
  final TaskCategory selectedCategory;
  final ValueChanged<TaskCategory> onChanged;

  const CategorySelector({
    super.key,
    required this.selectedCategory,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Category',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<TaskCategory>(
          initialValue: selectedCategory,
          dropdownColor: AppTheme.cardBg,
          items: TaskCategory.values.map((cat) {
            return DropdownMenuItem(
              value: cat,
              child: Text(cat.name.toUpperCase()),
            );
          }).toList(),
          onChanged: (val) {
            if (val != null) onChanged(val);
          },
        ),
      ],
    );
  }
}
