import 'package:flutter/material.dart';
import 'package:smart_todo/app/theme/app_theme.dart';

class DateTimePickerCard extends StatelessWidget {
  final String label;
  final String displayValue;
  final IconData icon;
  final VoidCallback onTap;

  const DateTimePickerCard({
    super.key,
    required this.label,
    required this.displayValue,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: AppTheme.cardBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  displayValue,
                  style: TextStyle(color: AppTheme.textPrimary),
                ),
                Icon(icon, size: 16, color: AppTheme.textSecondary),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
