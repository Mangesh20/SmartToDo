import 'package:flutter/material.dart';
import 'package:smart_todo/app/theme/app_theme.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';

class PrioritySelector extends StatelessWidget {
  final TaskPriority selectedPriority;
  final ValueChanged<TaskPriority> onChanged;

  const PrioritySelector({
    super.key,
    required this.selectedPriority,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: TaskPriority.values.map((pr) {
        final isSelected = selectedPriority == pr;
        Color btnColor = AppTheme.textSecondary;
        if (isSelected) {
          switch (pr) {
            case TaskPriority.high:
              btnColor = AppTheme.priorityHigh;
              break;
            case TaskPriority.medium:
              btnColor = AppTheme.priorityMedium;
              break;
            case TaskPriority.low:
              btnColor = AppTheme.priorityLow;
              break;
          }
        }
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                  color: isSelected ? btnColor : AppTheme.cardBg,
                  width: 1.5,
                ),
                backgroundColor:
                    isSelected
                        ? btnColor.withValues(alpha: 0.12)
                        : AppTheme.cardBg,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () => onChanged(pr),
              child: Text(
                pr.name.toUpperCase(),
                style: TextStyle(
                  color: isSelected ? btnColor : AppTheme.textSecondary,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
