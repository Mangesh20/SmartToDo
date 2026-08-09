import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_todo/app/di/injection_container.dart';
import 'package:smart_todo/app/theme/app_theme.dart';
import 'package:smart_todo/features/task/domain/entities/task.dart';
import 'package:smart_todo/features/task/domain/enums/recurrence_frequency.dart';
import 'package:smart_todo/features/task/domain/enums/task_category.dart';
import 'package:smart_todo/features/task/domain/enums/task_priority.dart';
import 'package:smart_todo/features/task/presentation/bloc/task_form_bloc.dart';
import 'package:smart_todo/features/task/presentation/widgets/date_time_picker_card.dart';
import 'package:smart_todo/features/task/presentation/widgets/priority_selector.dart';
import 'package:smart_todo/features/task/presentation/widgets/category_selector.dart';
import 'package:smart_todo/features/task/presentation/widgets/reminder_alert_selector.dart';
import 'package:smart_todo/features/task/presentation/widgets/repeat_frequency_selector.dart';

class TaskFormPage extends StatelessWidget {
  final Task? taskToEdit;
  final Task? taskToCopy;

  const TaskFormPage({super.key, this.taskToEdit, this.taskToCopy});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<TaskFormBloc>(),
      child: TaskFormView(taskToEdit: taskToEdit, taskToCopy: taskToCopy),
    );
  }
}

class TaskFormView extends StatefulWidget {
  final Task? taskToEdit;
  final Task? taskToCopy;

  const TaskFormView({super.key, this.taskToEdit, this.taskToCopy});

  @override
  State<TaskFormView> createState() => _TaskFormViewState();
}

class _TaskFormViewState extends State<TaskFormView> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _notesController;
  late TextEditingController _repeatCountController;

  late TaskCategory _category;
  late TaskPriority _priority;
  late RecurrenceFrequency _frequency;

  DateTime? _dueDate;
  TimeOfDay? _dueTime;
  Duration? _reminderOffset;

  bool get _isEditMode => widget.taskToEdit != null;

  @override
  void initState() {
    super.initState();
    final sourceTask = widget.taskToEdit ?? widget.taskToCopy;

    _titleController = TextEditingController(text: sourceTask?.title ?? '');
    _notesController = TextEditingController(text: sourceTask?.notes ?? '');
    _category = sourceTask?.category ?? TaskCategory.other;
    _priority = sourceTask?.priority ?? TaskPriority.medium;
    _frequency =
        widget.taskToEdit?.recurrenceFrequency ?? RecurrenceFrequency.none;
    _repeatCountController = TextEditingController(
      text: widget.taskToEdit != null && widget.taskToEdit!.repeatCount > 0
          ? widget.taskToEdit!.repeatCount.toString()
          : '0',
    );

    if (sourceTask?.dueAt != null) {
      _dueDate = sourceTask!.dueAt;
      _dueTime = TimeOfDay.fromDateTime(sourceTask.dueAt!);
    }

    if (sourceTask?.reminderAt != null && sourceTask?.dueAt != null) {
      final difference = sourceTask!.dueAt!.difference(sourceTask.reminderAt!);
      _reminderOffset = difference;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    _repeatCountController.dispose();
    super.dispose();
  }

  Future<void> _pickDueDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
    );
    if (picked != null) {
      setState(() {
        _dueDate = DateTime(
          picked.year,
          picked.month,
          picked.day,
          _dueTime?.hour ?? 12,
          _dueTime?.minute ?? 0,
        );
      });
    }
  }

  Future<void> _pickDueTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _dueTime ?? const TimeOfDay(hour: 12, minute: 0),
    );
    if (picked != null) {
      setState(() {
        _dueTime = picked;
        if (_dueDate != null) {
          _dueDate = DateTime(
            _dueDate!.year,
            _dueDate!.month,
            _dueDate!.day,
            picked.hour,
            picked.minute,
          );
        }
      });
    }
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;

    final repeatCount = int.tryParse(_repeatCountController.text) ?? 0;

    DateTime? finalDueAt;
    if (_dueDate != null) {
      finalDueAt = DateTime(
        _dueDate!.year,
        _dueDate!.month,
        _dueDate!.day,
        _dueTime?.hour ?? 12,
        _dueTime?.minute ?? 0,
      );
    }

    DateTime? finalReminderAt;
    if (finalDueAt != null && _reminderOffset != null) {
      finalReminderAt = finalDueAt.subtract(_reminderOffset!);
    }
    
    context.read<TaskFormBloc>().add(
      SubmitTaskForm(
        taskId: widget.taskToEdit?.id,
        seriesId: widget.taskToEdit?.seriesId,
        title: _titleController.text.trim(),
        notes: _notesController.text.trim().isEmpty
            ? null
            : _notesController.text.trim(),
        category: _category,
        priority: _priority,
        dueAt: finalDueAt,
        reminderAt: finalReminderAt,
        recurrenceFrequency: _frequency,
        repeatCount: repeatCount,
        isEditMode: _isEditMode,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditMode
              ? 'Edit Task'
              : widget.taskToCopy != null
              ? 'Copy As New'
              : 'Add Task',
        ),
      ),
      body: BlocConsumer<TaskFormBloc, TaskFormState>(
        listener: (context, state) {
          if (state is TaskFormSuccess) {
            Navigator.pop(context, true);
          }
          if (state is TaskFormFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppTheme.priorityHigh,
              ),
            );
          }
          if (state is AISuggestionsLoaded) {
            setState(() {
              _category = state.category;
              _priority = state.priority;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('AI Suggestions applied!'),
                backgroundColor: AppTheme.primaryViolet,
              ),
            );
          }
        },
        builder: (context, state) {
          final isSubmitting = state is TaskFormSubmitting;

          return Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(20.0),
              children: [
                // Task Name
                TextFormField(
                  controller: _titleController,
                  maxLength: 200,
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return 'Task title is required';
                    }
                    return null;
                  },
                  decoration: const InputDecoration(
                    labelText: 'Task Name',
                    hintText: 'What needs to be done?',
                  ),
                ),
                const SizedBox(height: 12),

                // AI Suggestion Button
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () {
                      context.read<TaskFormBloc>().add(
                        RequestAISuggestions(
                          title: _titleController.text,
                          notes: _notesController.text,
                        ),
                      );
                    },
                    icon: Icon(
                      Icons.psychology_rounded,
                      color: AppTheme.secondaryTeal,
                    ),
                    label: Text(
                      'AI Suggest Settings',
                      style: TextStyle(
                        color: AppTheme.secondaryTeal,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Category selection dropdown
                CategorySelector(
                  selectedCategory: _category,
                  onChanged: (val) => setState(() => _category = val),
                ),
                const SizedBox(height: 20),

                // Priority segmented picker
                Text(
                  'Priority',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                PrioritySelector(
                  selectedPriority: _priority,
                  onChanged: (pr) => setState(() => _priority = pr),
                ),
                const SizedBox(height: 24),

                // Due Date & Due Time
                Row(
                  children: [
                    Expanded(
                      child: DateTimePickerCard(
                        label: 'Due Date',
                        displayValue:
                            _dueDate == null
                                ? 'No Date'
                                : '${_dueDate!.day}/${_dueDate!.month}/${_dueDate!.year}',
                        icon: Icons.calendar_today_rounded,
                        onTap: _pickDueDate,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: DateTimePickerCard(
                        label: 'Due Time',
                        displayValue:
                            _dueTime == null
                                ? '12:00'
                                : '${_dueTime!.hour.toString().padLeft(2, '0')}:${_dueTime!.minute.toString().padLeft(2, '0')}',
                        icon: Icons.access_time_rounded,
                        onTap: _pickDueTime,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Reminders
                ReminderAlertSelector(
                  reminderOffset: _reminderOffset,
                  onChanged: (val) => setState(() => _reminderOffset = val),
                ),
                const SizedBox(height: 24),

                // Repeat Frequency (Visible only when creating new task or editing non-recurring)
                if (!_isEditMode) ...[
                  RepeatFrequencySelector(
                    frequency: _frequency,
                    repeatCountController: _repeatCountController,
                    onChanged: (val) {
                      setState(() {
                        _frequency = val;
                        if (val == RecurrenceFrequency.none) {
                          _repeatCountController.text = '0';
                        } else if (_repeatCountController.text == '0') {
                          _repeatCountController.text = '5';
                        }
                      });
                    },
                  ),
                ],

                // Notes
                TextFormField(
                  controller: _notesController,
                  maxLines: 4,
                  maxLength: 2000,
                  decoration: const InputDecoration(
                    labelText: 'Notes (Optional)',
                    hintText: 'Details or links...',
                  ),
                ),
                const SizedBox(height: 28),

                // Submit Button
                ElevatedButton(
                  onPressed: isSubmitting ? null : _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryViolet,
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child:
                      isSubmitting
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text(
                            _isEditMode ? 'SAVE CHANGES' : 'CREATE TASK',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
