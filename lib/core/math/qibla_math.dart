import 'dart:math' as math;

/// Great-Circle Qibla Calculation Service
/// 
/// Calculates exact Qibla direction bearing relative to true North
/// from any observer coordinates (latitude, longitude) towards the Holy Kaaba (21.4225° N, 39.8262° E).
class QiblaMath {
  static const double kaabaLat = 21.4225;
  static const double kaabaLng = 39.8262;

  /// Calculates Qibla bearing angle in degrees [0 to 360)
  static double calculateQiblaBearing(double userLat, double userLng) {
    final lat1 = userLat * math.pi / 180.0;
    final lon1 = userLng * math.pi / 180.0;
    const lat2 = kaabaLat * math.pi / 180.0;
    const lon2 = kaabaLng * math.pi / 180.0;

    final dLon = lon2 - lon1;

    final y = math.sin(dLon) * math.cos(lat2);
    final x = math.cos(lat1) * math.sin(lat2) - math.sin(lat1) * math.cos(lat2) * math.cos(dLon);

    final double bearing = math.atan2(y, x) * 180.0 / math.pi;
    return (bearing + 360.0) % 360.0;
  }
}
