import 'package:flutter/services.dart';

class LiveActivityService {
  static const MethodChannel _channel = MethodChannel('com.astrolabe.os/live_activity');

  /// تشغيل النشاط المباشر والجزيرة التفاعلية (Dynamic Island)
  static Future<bool> startLiveActivity({
    required String locationName,
    required String hijriDate,
    required String prayerName,
    required DateTime prayerTime,
    required double progress,
    required String medName,
    required String medDose,
    required bool isMedDue,
  }) async {
    try {
      final bool result = await _channel.invokeMethod('startLiveActivity', {
        'locationName': locationName,
        'hijriDate': hijriDate,
        'prayerName': prayerName,
        'nextPrayerEpoch': prayerTime.millisecondsSinceEpoch / 1000.0,
        'progress': progress.clamp(0.0, 1.0),
        'medName': medName,
        'medDose': medDose,
        'isMedDue': isMedDue,
      });
      return result;
    } catch (_) {
      return false;
    }
  }

  /// تحديث النشاط المباشر بالبيانات الحية
  static Future<bool> updateLiveActivity({
    required String prayerName,
    required DateTime prayerTime,
    required double progress,
    required String medName,
    required String medDose,
    required bool isMedDue,
  }) async {
    try {
      final bool result = await _channel.invokeMethod('updateLiveActivity', {
        'prayerName': prayerName,
        'nextPrayerEpoch': prayerTime.millisecondsSinceEpoch / 1000.0,
        'progress': progress.clamp(0.0, 1.0),
        'medName': medName,
        'medDose': medDose,
        'isMedDue': isMedDue,
      });
      return result;
    } catch (_) {
      return false;
    }
  }

  /// إنهاء النشاط المباشر
  static Future<bool> endLiveActivity() async {
    try {
      final bool result = await _channel.invokeMethod('endLiveActivity');
      return result;
    } catch (_) {
      return false;
    }
  }
}
