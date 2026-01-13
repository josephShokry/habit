import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:flutter_native_timezone/flutter_native_timezone.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin notificationsPlugin = 
      FlutterLocalNotificationsPlugin();
  
  static Future<void> initNotifications() async {
    // Initialize timezone database
    tz.initializeTimeZones();

    // final String timeZoneName = await FlutterNativeTimezone.getLocalTimezone();
    // tz.setLocalLocation(tz.getLocation(timeZoneName));
    
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    const settings = InitializationSettings(
      android: android,
      iOS: ios,
    );
    
    await notificationsPlugin.initialize(settings);
    
    // Request permissions for Android 13+ and iOS
    await _requestPermissions();
  }
  

  static Future<void> scheduleDailyNotificationAtTime(
    int id,
    String title, 
    String body, 
    DateTime fireTime,
    NotificationDetails notificationDetails ) async {
      
    final androidPlugin = notificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    
    final canScheduleExactAlarms = await androidPlugin?.canScheduleExactNotifications() ?? true;
    
    if (!canScheduleExactAlarms) {
      await androidPlugin?.requestExactAlarmsPermission();
      return;
    }

    await notificationsPlugin.zonedSchedule(
      id,
      title,
      body,
      _firstSchedual(fireTime),
      notificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  static Future<void> cancelDailyNotificationById(int id) async {
    await notificationsPlugin.cancel(id);
  }
  
  static Future<void> cancelAllNotifications() async {
    await notificationsPlugin.cancelAll();
  }
  
  static Future<List<PendingNotificationRequest>> getPendingNotifications() async {
    return await notificationsPlugin.pendingNotificationRequests();
  }

  static NotificationDetails createNotificationDetails({
    required String channelId,
    required String channelName,
    String? channelDescription,
    String? icon,
    Importance importance = Importance.high,
    Priority priority = Priority.high,
  }) {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        channelId,
        channelName,
        channelDescription: channelDescription,
        importance: importance,
        priority: priority,
        icon: icon ?? '@mipmap/ic_launcher',
        autoCancel: true,
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );
  }

  static Future<void> scheduleDailyNotifications() async {
    await scheduleDailyNotificationAtTime(
      0,
      '🎯 New Day, New Habits!',
      'Your habits for today are unlocked. Start building your best self!',
      DateTime.now().copyWith(hour: 22, minute: 0, second: 0), 
      createNotificationDetails(
        channelId: 'daily_habit_channel',
        channelName: 'Daily Habit Reminders',
        channelDescription: 'Daily notifications for habit unlocking',
      ),
    );

    await NotificationService.scheduleDailyNotificationAtTime(
      1,
      '☀️ Good Morning!',
      'Time to start your daily habits.',
      DateTime.now().copyWith(hour: 6, minute: 0),
      NotificationService.createNotificationDetails(
        channelId: 'morning_reminder',
        channelName: 'Morning Reminders',
        channelDescription: 'Daily morning habit reminders',
      ),
    );

    await NotificationService.scheduleDailyNotificationAtTime(
      2,
      '🌙 Evening Check-in',
      'Did you complete your habits today?',
      DateTime.now().copyWith(hour: 18, minute: 0),
      NotificationService.createNotificationDetails(
        channelId: 'evening_checkin',
        channelName: 'Evening Check-ins',
        channelDescription: 'Daily evening habit check-ins',
      ),
    );
  }

  static Future<void> _requestPermissions() async {
    // Android 13+ permission request
    final androidPlugin = notificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    await androidPlugin?.requestNotificationsPermission();
    
    // Request exact alarm permission for Android 12+
    await androidPlugin?.requestExactAlarmsPermission();
    
    // iOS permission request
    final iosPlugin = notificationsPlugin
        .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
    await iosPlugin?.requestPermissions(
      alert: true,
      badge: true,
      sound: true,
    );
  }
  
  static tz.TZDateTime _firstSchedual(DateTime time) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
      time.second,
    );
    
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    
    return scheduledDate;
  }
  
}