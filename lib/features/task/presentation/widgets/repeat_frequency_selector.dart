import 'package:flutter/material.dart';
import 'package:smart_todo/app/theme/app_theme.dart';
import 'package:smart_todo/features/task/domain/enums/recurrence_frequency.dart';

class RepeatFrequencySelector extends StatelessWidget {
  final RecurrenceFrequency frequency;
  final ValueChanged<RecurrenceFrequency> onChanged;
  final TextEditingController repeatCountController;

  const RepeatFrequencySelector({
    super.key,
    required this.frequency,
    required this.onChanged,
    required this.repeatCountController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Repeat Frequency',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<RecurrenceFrequency>(
          initialValue: frequency,
          dropdownColor: AppTheme.cardBg,
          items: RecurrenceFrequency.values.map((freq) {
            return DropdownMenuItem(
              value: freq,
              child: Text(freq.name.toUpperCase()),
            );
          }).toList(),
          onChanged: (val) {
            if (val != null) {
              onChanged(val);
            }
          },
        ),
        const SizedBox(height: 20),
        if (frequency != RecurrenceFrequency.none) ...[
          TextFormField(
            controller: repeatCountController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Occurrence Count',
              hintText: 'Number of occurrences to pre-generate',
            ),
          ),
          const SizedBox(height: 20),
        ],
      ],
    );
  }
}
