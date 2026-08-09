/// Contract interface for handling local notifications and reminders.
///
/// Source: docs/development/FEATURE_ROADMAP.md
abstract class NotificationRepository {
  /// Schedules a notification reminder for a task.
  Future<void> scheduleReminder({
    required int taskId,
    required DateTime reminderAt,
    required String title,
    required String body,
  });

  /// Cancels a scheduled task reminder.
  Future<void> cancelReminder(int taskId);
}
