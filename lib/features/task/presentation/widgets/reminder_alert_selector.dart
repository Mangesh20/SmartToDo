import 'package:flutter/material.dart';
import 'package:smart_todo/app/theme/app_theme.dart';

class ReminderAlertSelector extends StatelessWidget {
  final Duration? reminderOffset;
  final ValueChanged<Duration?> onChanged;

  const ReminderAlertSelector({
    super.key,
    required this.reminderOffset,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Reminder Alert',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<Duration?>(
          initialValue: reminderOffset,
          dropdownColor: AppTheme.cardBg,
          decoration: const InputDecoration(hintText: 'No Reminder'),
          items: const [
            DropdownMenuItem(value: null, child: Text('No Reminder')),
            DropdownMenuItem(
              value: Duration(minutes: 10),
              child: Text('10 minutes before'),
            ),
            DropdownMenuItem(
              value: Duration(hours: 1),
              child: Text('1 hour before'),
            ),
            DropdownMenuItem(
              value: Duration(days: 1),
              child: Text('1 day before'),
            ),
          ],
          onChanged: onChanged,
        ),
      ],
    );
  }
}
