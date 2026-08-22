import 'dart:convert';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_timezone/flutter_timezone.dart';

// معالج الأحداث في الخلفية (Background Action Handler)
@pragma('vm:entry-point')
void notificationTapBackground(NotificationResponse response) async {
  if (response.actionId == 'SNOOZE_ACTION') {
    final payload = response.payload;
    if (payload != null) {
      final data = jsonDecode(payload) as Map<String, dynamic>;
      final medId = data['medId'] as int;
      final medName = data['medName'] as String;
      final doseQuantity = data['doseQuantity'] ?? '1';

      // جدولة إعادة تنبيه جديدة بعد 10 دقائق
      await NotificationService().snoozeMedicationNotification(
        medId: medId,
        medName: medName,
        doseQuantity: doseQuantity.toString(),
        snoozeMinutes: 10,
      );
    }
  } else if (response.actionId == 'TAKE_ACTION') {
    // يمكن استدعاء دالة قاعدة البيانات لتحديث الجرعة إلى TAKEN
  }
}

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notificationsPlugin = FlutterLocalNotificationsPlugin();

  static const String channelPrayerId = 'prayer_times_channel';
  static const String channelMedicationId = 'medication_reminders_channel';

  /// تهيئة محرك الإشعارات والمناطق الزمنية
  Future<void> initialize() async {
    tz.initializeTimeZones();
    try {
      final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(currentTimeZone));
    } catch (_) {
      // Fallback timezone if device timezone lookup fails
      tz.setLocalLocation(tz.getLocation('Asia/Riyadh'));
    }

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // إعداد فئات الإشعارات لنظام iOS لدعم أزرار الإجراءات
    final DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      notificationCategories: [
        DarwinNotificationCategory(
          'MEDICATION_CATEGORY',
          actions: [
            DarwinNotificationAction.plain('TAKE_ACTION', 'أخذت الجرعة'),
            DarwinNotificationAction.plain('SNOOZE_ACTION', 'تأجيل 10 دقائق'),
          ],
        ),
      ],
    );

    final InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (response) => _handleNotificationTap(response),
      onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
    );
  }

  void _handleNotificationTap(NotificationResponse response) {
    if (response.actionId == 'SNOOZE_ACTION') {
      notificationTapBackground(response);
    }
  }

  /// طلب أذونات النظام على أندرويد 13+ و iOS
  Future<bool?> requestPermissions() async {
    final androidPlugin =
        _notificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    final androidGranted = await androidPlugin?.requestNotificationsPermission();

    final iosPlugin =
        _notificationsPlugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
    final iosGranted = await iosPlugin?.requestPermissions(alert: true, badge: true, sound: true);

    return (androidGranted ?? true) && (iosGranted ?? true);
  }

  /// 1. جدولة تنبيه أذان الصلاة
  Future<void> schedulePrayerNotification({
    required int id,
    required String prayerName,
    required DateTime scheduledDateTime,
  }) async {
    final tz.TZDateTime tzTime = tz.TZDateTime.from(scheduledDateTime, tz.local);
    if (tzTime.isBefore(tz.TZDateTime.now(tz.local))) return;

    await _notificationsPlugin.zonedSchedule(
      id,
      'حان الآن وقت $prayerName',
      'حيّ على الصلاة، حيّ على الفلاح',
      tzTime,
      NotificationDetails(
        android: AndroidNotificationDetails(
          channelPrayerId,
          'تنبيهات مواقيت الصلاة',
          channelDescription: 'إشعارات الأذان والصلوات المفروضة',
          importance: Importance.max,
          priority: Priority.high,
          sound: const RawResourceAndroidNotificationSound('athan_short'),
          playSound: true,
        ),
        iOS: const DarwinNotificationDetails(
          sound: 'athan_short.aiff',
          presentAlert: true,
          presentSound: true,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  /// 2. جدولة منبه الأدوية مع أزرار التفاعل (Take / Snooze)
  Future<void> scheduleMedicationNotification({
    required int medId,
    required String medName,
    required String doseQuantity,
    required DateTime scheduledDateTime,
    bool isCritical = false,
  }) async {
    final tz.TZDateTime tzTime = tz.TZDateTime.from(scheduledDateTime, tz.local);
    if (tzTime.isBefore(tz.TZDateTime.now(tz.local))) return;

    final payload = jsonEncode({
      'medId': medId,
      'medName': medName,
      'doseQuantity': doseQuantity,
    });

    await _notificationsPlugin.zonedSchedule(
      medId,
      'موعد جرعة: $medName',
      'الجرعة المقررة: $doseQuantity • اضغط لتأكيد الجرعة أو التأجيل',
      tzTime,
      NotificationDetails(
        android: AndroidNotificationDetails(
          channelMedicationId,
          'منبه الأدوية والعلاجات',
          channelDescription: 'تذكيرات الجرعات والأدوية الدورية',
          importance: isCritical ? Importance.max : Importance.high,
          priority: isCritical ? Priority.max : Priority.high,
          category: AndroidNotificationCategory.alarm,
          fullScreenIntent: isCritical,
          actions: [
            const AndroidNotificationAction(
              'TAKE_ACTION',
              'أخذت الجرعة',
              showsUserInterface: true,
            ),
            const AndroidNotificationAction(
              'SNOOZE_ACTION',
              'تأجيل 10 دقائق',
              showsUserInterface: false,
            ),
          ],
        ),
        iOS: const DarwinNotificationDetails(
          categoryIdentifier: 'MEDICATION_CATEGORY',
          presentAlert: true,
          presentSound: true,
        ),
      ),
      payload: payload,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  /// 3. إعادة التنبيه (Snooze Logic)
  Future<void> snoozeMedicationNotification({
    required int medId,
    required String medName,
    required String doseQuantity,
    int snoozeMinutes = 10,
  }) async {
    final snoozeTime = DateTime.now().add(Duration(minutes: snoozeMinutes));
    final snoozeNotificationId = medId + 100000; // معرّف فريد لتنبيه التأجيل

    await scheduleMedicationNotification(
      medId: snoozeNotificationId,
      medName: '$medName (مؤجلة)',
      doseQuantity: doseQuantity,
      scheduledDateTime: snoozeTime,
    );
  }

  /// إلغاء تنبيه معين
  Future<void> cancelNotification(int id) async {
    await _notificationsPlugin.cancel(id);
  }

  /// إلغاء جميع التنبيهات
  Future<void> cancelAll() async {
    await _notificationsPlugin.cancelAll();
  }
}
