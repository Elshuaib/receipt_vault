import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  // 1. Initialize
  Future<void> init() async {
    tz.initializeTimeZones();
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const iosSettings = DarwinInitializationSettings();
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    await _plugin.initialize(initSettings);
  }

  // 2. Request Permissions (Required for Android 13+)
  Future<bool> requestPermissions() async {
    final bool? granted = await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
    return granted ?? false;
  }

  // 3. Schedule Logic
  Future<void> scheduleWarrantyReminder({
    required int id,
    required String merchantName,
    required DateTime expiryDate,
  }) async {
    final reminderDate = expiryDate.subtract(const Duration(days: 1));
    if (reminderDate.isBefore(DateTime.now())) return;

    const androidDetails = AndroidNotificationDetails(
      'warranty_channel',
      'Warranty Reminders',
      importance: Importance.high,
      priority: Priority.high,
    );
    const notificationDetails = NotificationDetails(android: androidDetails);

    await _plugin.zonedSchedule(
      id,
      'Warranty Expiring Soon!',
      'Your warranty for $merchantName expires tomorrow.',
      tz.TZDateTime.from(reminderDate, tz.local),
      notificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  // 4. INSTANT TEST NOTIFICATION (This was missing!)
  Future<void> showInstantNotification() async {
    const androidDetails = AndroidNotificationDetails(
      'warranty_channel',
      'Warranty Reminders',
      importance: Importance.max,
      priority: Priority.high,
    );
    const details = NotificationDetails(android: androidDetails);

    await _plugin.show(
      0, // ID (0 for test)
      'Test Notification',
      'If you see this, notifications are working!',
      details,
    );
  }
}
