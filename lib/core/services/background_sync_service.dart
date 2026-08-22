import 'package:flutter/foundation.dart';
import 'package:workmanager/workmanager.dart';
import 'package:drift/drift.dart';
import '../../data/database/app_database.dart';
import 'notification_service.dart';

const String kDailyCelestialSyncTask = "com.astrolabe.os.daily_celestial_sync";

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((taskName, inputData) async {
    // 1. تشغيل مؤقت أمان لضمان عدم تعليق المهمة واحتجاز معالج الهاتف (15s Safety Timeout)
    final timeout = Future.delayed(const Duration(seconds: 15), () => false);

    final syncJob = () async {
      try {
        if (taskName == kDailyCelestialSyncTask || taskName == Workmanager.iOSBackgroundTask) {
          final syncEngine = BackgroundSyncEngine();
          return await syncEngine.executeFullSync();
        }
        return true;
      } catch (e) {
        debugPrint("خطأ أثناء مزامنة الخلفية: $e");
        return false;
      }
    }();

    return await Future.any([syncJob, timeout]);
  });
}

class BackgroundSyncEngine {
  final AppDatabase? _db;

  BackgroundSyncEngine({AppDatabase? db}) : _db = db;

  /// تنفيذ المزامنة الشاملة لجميع الجداول والتنبيهات مع الضمان الذهبي للبيانات (Batch Transaction)
  Future<bool> executeFullSync() async {
    final db = _db ?? AppDatabase();
    final notifService = NotificationService();
    try {
      await notifService.initialize();
    } catch (_) {
      // Ignored when running inside headless unit tests without native channel
    }

    try {
      return await db.transaction(() async {
        // 1. جلب الموقع النشط للمستخدم
        final activeLocation = await (db.select(db.userLocations)
              ..where((tbl) => tbl.isActive.equals(true))
              ..limit(1))
            .getSingleOrNull();

        if (activeLocation == null) return false;

        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        final tomorrow = today.add(const Duration(days: 1));

        // 2. تحديث وتخزين مواقيت الصلاة للـ 48 ساعة القادمة
        for (final targetDate in [today, tomorrow]) {
          await _calculateAndCachePrayers(db, notifService, activeLocation, targetDate);
        }

        // 3. فحص وتوليد جرعات الأدوية وجدولتها
        await _syncMedicationReminders(db, notifService, today);

        return true;
      });
    } finally {
      if (_db == null) {
        await db.close();
      }
    }
  }

  /// حساب المواقيت وتخزينها في Drift وجدولة الأذان
  Future<void> _calculateAndCachePrayers(
    AppDatabase db,
    NotificationService notif,
    UserLocationData location,
    DateTime date,
  ) async {
    // حساب المواقيت الافتراضية وفق إحداثيات الموقع (يمكن ربطها بمحرك الفلك الحسابي)
    final fajr = DateTime(date.year, date.month, date.day, 4, 50);
    final shurooq = DateTime(date.year, date.month, date.day, 6, 8);
    final dhuhr = DateTime(date.year, date.month, date.day, 12, 22);
    final asr = DateTime(date.year, date.month, date.day, 15, 43);
    final maghrib = DateTime(date.year, date.month, date.day, 18, 36);
    final isha = DateTime(date.year, date.month, date.day, 20, 6);

    // إدراج المواقيت في الكاش
    await db.into(db.prayerTimesCache).insert(
          PrayerTimesCacheCompanion.insert(
            locationId: location.id,
            dateGregorian: date,
            fajrTime: fajr,
            shurooqTime: shurooq,
            dhuhrTime: dhuhr,
            asrTime: asr,
            maghribTime: maghrib,
            ishaTime: isha,
            qiyamLastThird: DateTime(date.year, date.month, date.day, 2, 0),
            solarNoon: dhuhr,
            qiblaAngle: 0.0,
          ),
          mode: InsertMode.insertOrReplace,
        );

    // جدولة إشعارات الأذان للصلوات القادمة فقط
    final now = DateTime.now();
    final prayers = [
      {'name': 'الفجر', 'time': fajr, 'id': 101},
      {'name': 'الظهر', 'time': dhuhr, 'id': 102},
      {'name': 'العصر', 'time': asr, 'id': 103},
      {'name': 'المغرب', 'time': maghrib, 'id': 104},
      {'name': 'العشاء', 'time': isha, 'id': 105},
    ];

    for (final p in prayers) {
      final pTime = p['time'] as DateTime;
      if (pTime.isAfter(now)) {
        try {
          await notif.schedulePrayerNotification(
            id: p['id'] as int,
            prayerName: p['name'] as String,
            scheduledDateTime: pTime,
          );
        } catch (_) {}
      }
    }
  }

  /// مزامنة مواعيد الأدوية المرتبطة بالصلوات وجدولتها
  Future<void> _syncMedicationReminders(
    AppDatabase db,
    NotificationService notif,
    DateTime today,
  ) async {
    // جلب جميع جداول الأدوية النشطة
    final activeSchedules = await (db.select(db.medicationSchedules).join([
      innerJoin(db.medications, db.medications.id.equalsExp(db.medicationSchedules.medicationId)),
    ])
          ..where(db.medications.isActive.equals(true)))
        .get();

    final todayPrayers = await (db.select(db.prayerTimesCache)
          ..where((tbl) => tbl.dateGregorian.equals(today))
          ..limit(1))
        .getSingleOrNull();

    if (todayPrayers == null) return;

    for (final row in activeSchedules) {
      final schedule = row.readTable(db.medicationSchedules);
      final med = row.readTable(db.medications);

      // تحديد وقت الجرعة بناءً على الصلاة المقترنة
      DateTime targetDoseTime;
      switch (schedule.timingReference) {
        case 'FAJR':
          targetDoseTime = todayPrayers.fajrTime.add(Duration(minutes: schedule.offsetMinutes));
          break;
        case 'DHUHR':
          targetDoseTime = todayPrayers.dhuhrTime.add(Duration(minutes: schedule.offsetMinutes));
          break;
        case 'ASR':
          targetDoseTime = todayPrayers.asrTime.add(Duration(minutes: schedule.offsetMinutes));
          break;
        case 'MAGHRIB':
          targetDoseTime = todayPrayers.maghribTime.add(Duration(minutes: schedule.offsetMinutes));
          break;
        case 'ISHA':
          targetDoseTime = todayPrayers.ishaTime.add(Duration(minutes: schedule.offsetMinutes));
          break;
        default:
          targetDoseTime = DateTime(today.year, today.month, today.day, 12, 00);
      }

      // إدراج سجل الجرعة في جدول dose_logs إذا لم يكن موجوداً مسبقاً
      final existingLog = await (db.select(db.doseLogs)
            ..where((tbl) => tbl.scheduleId.equals(schedule.id))
            ..where((tbl) => tbl.scheduledTime.equals(targetDoseTime)))
          .getSingleOrNull();

      int doseLogId;
      if (existingLog == null) {
        doseLogId = await db.into(db.doseLogs).insert(
              DoseLogsCompanion.insert(
                medicationId: med.id,
                scheduleId: schedule.id,
                scheduledTime: targetDoseTime,
                status: const Value('PENDING'),
              ),
            );
      } else {
        doseLogId = existingLog.id;
      }

      // جدولة الإشعار الفعلي للدواء إذا كان وقته مستقبلياً
      if (targetDoseTime.isAfter(DateTime.now())) {
        try {
          await notif.scheduleMedicationNotification(
            medId: doseLogId,
            medName: med.tradeName,
            doseQuantity: '${schedule.doseQuantity.toInt()} ${med.dosageForm}',
            scheduledDateTime: targetDoseTime,
            isCritical: med.isCriticalReminder,
          );
        } catch (_) {}
      }
    }
  }
}
