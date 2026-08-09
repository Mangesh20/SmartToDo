import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:smart_todo/features/task/domain/repositories/notification_repository.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationRepositoryImpl implements NotificationRepository {
  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  NotificationRepositoryImpl(this._plugin);

  Future<void> initialize() async {
    if (_initialized) return;

    tz.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _plugin.initialize(settings: initSettings);
    _initialized = true;
  }

  @override
  Future<void> scheduleReminder({
    required int taskId,
    required DateTime reminderAt,
    required String title,
    required String body,
  }) async {
    await initialize();

    if (reminderAt.isBefore(DateTime.now())) return;

    const androidDetails = AndroidNotificationDetails(
      'task_reminders',
      'Task Reminders',
      channelDescription: 'Notifications for task reminders',
      importance: Importance.high,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails();

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    final scheduledDate = tz.TZDateTime.from(reminderAt, tz.local);

    await _plugin.zonedSchedule(
      id: taskId,
      title: title,
      body: body,
      scheduledDate: scheduledDate,
      notificationDetails: details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  @override
  Future<void> cancelReminder(int taskId) async {
    await initialize();
    await _plugin.cancel(id: taskId);
  }
}
