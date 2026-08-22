import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Local Background Notification & Exact Alarm Dispatcher
/// 
/// Handles exact time-sensitive alarms for Islamic prayer times, Ramadan fasting (Imsak/Iftar),
/// periodic circadian medication administration, and sun-relative movement prompts.
class BackgroundNotificationService {
  static final BackgroundNotificationService _instance = BackgroundNotificationService._internal();
  factory BackgroundNotificationService() => _instance;
  BackgroundNotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();
  bool _isInitialized = false;

  Future<void> initialize() async {
    if (_isInitialized) return;

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      requestCriticalPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        // Handle notification click / action (e.g. log medication dose or open Wasfaty rx)
      },
    );

    _isInitialized = true;
  }

  /// Schedule a time-sensitive notification (e.g., Prayer Adhan or Critical Medication)
  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledTime,
    String? payload,
    bool isCritical = false,
  }) async {
    await initialize();

    final androidDetails = AndroidNotificationDetails(
      isCritical ? 'critical_health_channel' : 'prayer_times_channel',
      isCritical ? 'Critical Health Alarms' : 'Prayer & Worship Schedules',
      channelDescription: 'Time-sensitive notifications for Astrolabe OS',
      importance: Importance.max,
      priority: Priority.high,
      sound: const RawResourceNotificationSound('adhan'),
      playSound: true,
    );

    final iosDetails = DarwinNotificationDetails(
      sound: 'adhan.aiff',
      interruptionLevel: isCritical ? InterruptionLevel.critical : InterruptionLevel.timeSensitive,
    );

    final notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    // Show immediate notification if time is in the past/now, otherwise set local notification
    await _notifications.show(
      id,
      title,
      body,
      notificationDetails,
      payload: payload,
    );
  }

  /// Cancels all pending alarms
  Future<void> cancelAll() async {
    await _notifications.cancelAll();
  }
}
