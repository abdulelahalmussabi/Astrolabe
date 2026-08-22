import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../core/math/astrolabe_stereographic.dart';

class AstrolabeCanvasPainter extends CustomPainter {
  final double sunAltitude;
  final double sunAzimuth;
  final double observerLatitude;

  AstrolabeCanvasPainter({
    required this.sunAltitude,
    required this.sunAzimuth,
    required this.observerLatitude,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 * 0.9;

    final stereoEngine = AstrolabeStereographicEngine(
      latitudeDegrees: observerLatitude,
      plateRadius: radius * 0.85,
    );

    // 1. Draw Astrolabe Mater (Outer Brass Rim)
    final rimPaint = Paint()
      ..color = const Color(0xFFD4AF37) // Antique Gold / Brass
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0;

    final bgPaint = Paint()
      ..color = const Color(0xFF0F172A); // Dark Celestial Navy

    canvas.drawCircle(center, radius, bgPaint);
    canvas.drawCircle(center, radius, rimPaint);
    canvas.drawCircle(center, radius * 0.98, rimPaint..strokeWidth = 1.5);

    // 2. Draw Almucantars (Altitude Circles)
    final almucantarPaint = Paint()
      ..color = const Color(0x6638BDF8) // Soft Light Blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final horizonPaint = Paint()
      ..color = const Color(0xFFF59E0B) // Amber Horizon Line
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    for (double alt = 0; alt <= 75; alt += 15) {
      final arc = stereoEngine.calculateAlmucantar(alt);
      final circleCenter = Offset(center.dx + arc.center.x, center.dy - arc.center.y);

      if (arc.radius.isFinite && arc.radius > 0) {
        canvas.drawCircle(
          circleCenter,
          arc.radius,
          alt == 0 ? horizonPaint : almucantarPaint,
        );
      }
    }

    // 3. Draw Azimuth Arcs
    final azimuthPaint = Paint()
      ..color = const Color(0x3394A3B8) // Slate translucent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    for (double az = 0; az < 360; az += 30) {
      final arc = stereoEngine.calculateAzimuthCircle(az);
      if (arc.radius.isFinite && arc.radius < radius * 3) {
        final circleCenter = Offset(center.dx + arc.center.x, center.dy - arc.center.y);
        canvas.drawCircle(circleCenter, arc.radius, azimuthPaint);
      }
    }

    // 4. Draw Zenith Point
    final zenithPaint = Paint()..color = const Color(0xFF38BDF8);
    canvas.drawCircle(center, 3.0, zenithPaint);

    // 5. Draw Celestial Meridian (North-South vertical line)
    final meridianPaint = Paint()
      ..color = const Color(0x44CBD5E1)
      ..strokeWidth = 1.0;
    canvas.drawLine(
      Offset(center.dx, center.dy - radius * 0.95),
      Offset(center.dx, center.dy + radius * 0.95),
      meridianPaint,
    );

    // 6. Draw East-West Line
    canvas.drawLine(
      Offset(center.dx - radius * 0.95, center.dy),
      Offset(center.dx + radius * 0.95, center.dy),
      meridianPaint,
    );

    // 7. Calculate and Draw Current Sun Position using Stereographic Projection
    final sunPlanar = stereoEngine.projectHorizontalToPlanar(sunAltitude, sunAzimuth);
    final sunOffset = Offset(center.dx + sunPlanar.x, center.dy - sunPlanar.y);

    // Sun Glow effect
    final sunGlowPaint = Paint()
      ..color = const Color(0x66F59E0B)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawCircle(sunOffset, 12, sunGlowPaint);

    final sunBodyPaint = Paint()..color = const Color(0xFFFBBF24); // Glowing Golden Sun
    canvas.drawCircle(sunOffset, 6, sunBodyPaint);

    // Draw Rete Star Pointer line to Sun
    final retePointerPaint = Paint()
      ..color = const Color(0xFFFBBF24)
      ..strokeWidth = 1.5;
    canvas.drawLine(center, sunOffset, retePointerPaint);
  }

  @override
  bool shouldRepaint(covariant AstrolabeCanvasPainter oldDelegate) {
    return oldDelegate.sunAltitude != sunAltitude ||
        oldDelegate.sunAzimuth != sunAzimuth ||
        oldDelegate.observerLatitude != observerLatitude;
  }
}
