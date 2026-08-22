import 'package:flutter/services.dart';

class AndroidWidgetService {
  static const MethodChannel _channel = MethodChannel('com.astrolabe.os/android_widget');

  /// تحديث بيانات ودجت أندرويد الرئيسية (Jetpack Glance Widget)
  static Future<bool> updateWidgetData({
    required String prayerName,
    required String prayerTime,
    required double progress,
    required String hijriDate,
    required String medName,
    required String medDose,
    required bool isMedDue,
  }) async {
    try {
      final bool result = await _channel.invokeMethod('updateWidgetData', {
        'prayerName': prayerName,
        'prayerTime': prayerTime,
        'progress': progress.clamp(0.0, 1.0),
        'hijriDate': hijriDate,
        'medName': medName,
        'medDose': medDose,
        'isMedDue': isMedDue,
      });
      return result;
    } catch (_) {
      return false;
    }
  }
}
