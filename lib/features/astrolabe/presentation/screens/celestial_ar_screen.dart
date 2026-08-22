import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:geolocator/geolocator.dart';
import '../../../../core/math/celestial_catalog.dart';

class CelestialArScreen extends StatefulWidget {
  final List<CameraDescription> cameras;

  const CelestialArScreen({super.key, required this.cameras});

  @override
  State<CelestialArScreen> createState() => _CelestialArScreenState();
}

class _CelestialArScreenState extends State<CelestialArScreen> {
  CameraController? _cameraController;
  StreamSubscription? _compassSub;
  StreamSubscription? _accelerometerSub;

  double _deviceHeading = 0.0; // زاوية البوصلة (Azimuth)
  double _devicePitch = 45.0;   // زاوية ميل الهاتف للأعلى نحو السماء (Altitude)
  double _userLat = 21.42;     // مكة المكرمة افتراضياً
  double _userLng = 39.82;

  @override
  void initState() {
    super.initState();
    _initCamera();
    _initSensors();
  }

  Future<void> _initCamera() async {
    if (widget.cameras.isEmpty) return;
    _cameraController = CameraController(
      widget.cameras.first,
      ResolutionPreset.high,
      enableAudio: false,
    );
    await _cameraController!.initialize();
    if (mounted) setState(() {});
  }

  void _initSensors() async {
    // 1. تحديد موقع المستخدم
    final pos = await Geolocator.getLastKnownPosition();
    if (pos != null) {
      _userLat = pos.latitude;
      _userLng = pos.longitude;
    }

    // 2. تتبع البوصلة (Heading)
    _compassSub = FlutterCompass.events?.listen((event) {
      if (event.heading != null) {
        setState(() => _deviceHeading = (event.heading! + 360) % 360);
      }
    });

    // 3. تتبع ميل الجهاز الرأسي عبر حساس التسارع (Pitch / Elevation Angle)
    _accelerometerSub = accelerometerEvents.listen((event) {
      // حساب زاوية الرفع بالنسبة للأفق
      final pitchRad = math.atan2(event.z, math.sqrt(event.x * event.x + event.y * event.y));
      final pitchDeg = pitchRad * 180.0 / math.pi;
      setState(() => _devicePitch = pitchDeg.clamp(-90.0, 90.0));
    });
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _compassSub?.cancel();
    _accelerometerSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator(color: Color(0xFFD4AF37))),
      );
    }

    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. خلفية الكاميرا الحية
          CameraPreview(_cameraController!),

          // 2. طبقة الرسم الفلكي بالواقع المعزز (AR Overlay)
          CustomPaint(
            size: size,
            painter: CelestialArPainter(
              heading: _deviceHeading,
              pitch: _devicePitch,
              latitude: _userLat,
              longitude: _userLng,
              stars: CelestialCatalog.historicStars,
            ),
          ),

          // 3. شريط الرأس والبيانات الفلكية
          Positioned(
            top: 44,
            left: 16,
            right: 16,
            child: _buildHudHeader(),
          ),
        ],
      ),
    );
  }

  Widget _buildHudHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0E17).withOpacity(0.75),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: const [
              Icon(Icons.auto_awesome, color: Color(0xFFD4AF37), size: 18),
              SizedBox(width: 8),
              Text(
                'رادار نجوم الإسطرلاب',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ],
          ),
          Text(
            'السمت: ${_deviceHeading.toInt()}° • الارتفاع: ${_devicePitch.toInt()}°',
            style: const TextStyle(color: Color(0xFF38BDF8), fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

/// الرسام البصري لإسقاط النجوم على شاشة الكاميرا
class CelestialArPainter extends CustomPainter {
  final double heading;
  final double pitch;
  final double latitude;
  final double longitude;
  final List<AstrolabeStar> stars;

  // زاوية رؤية الكاميرا الافتراضية
  final double fovH = 60.0;
  final double fovV = 80.0;

  CelestialArPainter({
    required this.heading,
    required this.pitch,
    required this.latitude,
    required this.longitude,
    required this.stars,
  });

  double _degToRad(double d) => d * math.pi / 180.0;
  double _radToDeg(double r) => r * 180.0 / math.pi;

  /// حساب التوقيت النجمي المحلي التقريبي (Local Sidereal Time)
  double _calculateLST() {
    final now = DateTime.now().toUtc();
    final jd = 2440587.5 + (now.millisecondsSinceEpoch / 86400000.0);
    final d = jd - 2451545.0;
    double gmst = 18.697374558 + 24.06570982441908 * d;
    gmst = gmst % 24.0;
    if (gmst < 0) gmst += 24.0;
    double lst = gmst + (longitude / 15.0);
    return (lst + 24.0) % 24.0;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final lst = _calculateLST();
    final phi = _degToRad(latitude);

    for (final star in stars) {
      // 1. حساب زاوية الساعة
      double haHours = lst - star.rightAscensionHours;
      double haRad = _degToRad(haHours * 15.0);
      double decRad = _degToRad(star.declinationDeg);

      // 2. حساب زاوية الارتفاع (Altitude)
      double sinAlt = math.sin(decRad) * math.sin(phi) + math.cos(decRad) * math.cos(phi) * math.cos(haRad);
      double altRad = math.asin(sinAlt);
      double starAlt = _radToDeg(altRad);

      // 3. حساب زاوية السمت (Azimuth)
      double cosAz = (math.sin(decRad) - math.sin(phi) * math.sin(altRad)) / (math.cos(phi) * math.cos(altRad));
      cosAz = cosAz.clamp(-1.0, 1.0);
      double starAz = _radToDeg(math.acos(cosAz));
      if (math.sin(haRad) > 0) starAz = 360.0 - starAz;

      // 4. حساب الفارق الزاوي النسبي مع توجيه كاميرا الهاتف
      double deltaAz = starAz - heading;
      if (deltaAz > 180) deltaAz -= 360;
      if (deltaAz < -180) deltaAz += 360;

      double deltaAlt = starAlt - pitch;

      // 5. التحقق مما إذا كان النجم داخل مجال رؤية الكاميرا الحالي
      if (deltaAz.abs() <= fovH / 2 && deltaAlt.abs() <= fovV / 2) {
        final screenX = (size.width / 2) + (deltaAz / (fovH / 2)) * (size.width / 2);
        final screenY = (size.height / 2) - (deltaAlt / (fovV / 2)) * (size.height / 2);

        _drawStarMarker(canvas, Offset(screenX, screenY), star);
      }
    }
  }

  void _drawStarMarker(Canvas canvas, Offset pos, AstrolabeStar star) {
    // هالة مضيئة ذهبية حول موضع النجم
    final glowPaint = Paint()
      ..color = const Color(0xFFD4AF37).withOpacity(0.4)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    canvas.drawCircle(pos, 10, glowPaint);

    // نقطة النجم المركزية
    canvas.drawCircle(pos, 3.5, Paint()..color = Colors.white);

    // مؤشر الإسطرلاب المدبب (Rete Pointer)
    final pointerPath = Path()
      ..moveTo(pos.dx, pos.dy - 6)
      ..lineTo(pos.dx - 4, pos.dy - 16)
      ..lineTo(pos.dx + 4, pos.dy - 16)
      ..close();
    canvas.drawPath(pointerPath, Paint()..color = const Color(0xFFD4AF37));

    // اسم النجم العربي والتاريخي
    final textPainter = TextPainter(
      text: TextSpan(
        children: [
          TextSpan(
            text: '${star.arabicName}\n',
            style: const TextStyle(color: Color(0xFFE6C65B), fontSize: 11, fontWeight: FontWeight.bold),
          ),
          TextSpan(
            text: star.englishName,
            style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 9),
          ),
        ],
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.rtl,
    )..layout();

    textPainter.paint(canvas, Offset(pos.dx - textPainter.width / 2, pos.dy + 8));
  }

  @override
  bool shouldRepaint(covariant CelestialArPainter oldDelegate) {
    return oldDelegate.heading != heading || oldDelegate.pitch != pitch;
  }
}
