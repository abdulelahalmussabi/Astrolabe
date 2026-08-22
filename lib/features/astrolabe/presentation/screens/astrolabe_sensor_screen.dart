import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import '../../../../core/math/qibla_math.dart';
import '../controllers/compass_stream_filter.dart';

class AstrolabeSensorScreen extends StatefulWidget {
  const AstrolabeSensorScreen({super.key});

  @override
  State<AstrolabeSensorScreen> createState() => _AstrolabeSensorScreenState();
}

class _AstrolabeSensorScreenState extends State<AstrolabeSensorScreen> with WidgetsBindingObserver {
  StreamSubscription<double>? _compassSubscription;
  double _deviceHeading = 0.0; // اتجاه الجهاز الحالي من البوصلة
  double _qiblaBearing = 0.0;   // زاوية القبلة المحسوبة
  bool _isArMode = false;       // تبديل بين وضع القبلة ووضع رصد السماء

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initLocation();
    _startCompassStream();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _startCompassStream(); // استئناف استماع البوصلة عند عودة التطبيق
    } else if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive) {
      _stopCompassStream();  // إيقاف فوري لتوفير طاقة البطارية والمشغلات
    }
  }

  void _startCompassStream() {
    _compassSubscription?.cancel();
    try {
      _compassSubscription = FlutterCompass.events
          ?.filterAngularJitter(thresholdDegrees: 0.8)
          .listen((heading) {
        if (mounted) {
          setState(() {
            _deviceHeading = heading;
          });
        }
      });
    } catch (_) {}
  }

  void _stopCompassStream() {
    _compassSubscription?.cancel();
    _compassSubscription = null;
  }

  Future<void> _initLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (serviceEnabled) {
        LocationPermission permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        }
        if (permission != LocationPermission.denied && permission != LocationPermission.deniedForever) {
          Position position = await Geolocator.getCurrentPosition();
          if (mounted) {
            setState(() {
              _qiblaBearing = QiblaMath.calculateQiblaBearing(position.latitude, position.longitude);
            });
          }
        }
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _qiblaBearing = QiblaMath.calculateQiblaBearing(24.7136, 46.6753);
        });
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _stopCompassStream();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double targetRotation = _isArMode 
        ? -(_deviceHeading * math.pi / 180.0) 
        : -((_deviceHeading - _qiblaBearing) * math.pi / 180.0);

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E17),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('الموجه الفلكي والقبلة التفاعلية', style: TextStyle(fontSize: 16)),
        actions: [
          IconButton(
            icon: Icon(_isArMode ? Icons.explore : Icons.camera_alt, color: const Color(0xFFD4AF37)),
            onPressed: () {
              setState(() => _isArMode = !_isArMode);
              HapticFeedback.mediumImpact();
            },
          )
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            _isArMode ? 'وضع الواقع المعزز (مطابقة السماء)' : 'مؤشر القبلة التلقائي',
            style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
          ),
          const SizedBox(height: 20),
          
          // عزل طبقات الرسم الجرافيكي (Canvas Layer Isolation) باستخدام RepaintBoundary
          Center(
            child: SizedBox(
              width: 320,
              height: 320,
              child: Stack(
                children: [
                  // 1. الطبقة الثابتة (الصفيحة النحاسية الخارجية - تُكاش وتُرسم مرة واحدة)
                  const RepaintBoundary(
                    child: StaticPlateWidget(),
                  ),
                  
                  // 2. الطبقة المتحركة المعزولة (شبكة الإسطرلاب والمؤشر فقط)
                  RepaintBoundary(
                    child: Transform.rotate(
                      angle: targetRotation,
                      child: CustomPaint(
                        size: const Size(320, 320),
                        painter: AstrolabeSensorPainter(heading: _deviceHeading, qibla: _qiblaBearing),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInfoBadge('اتجاه الجهاز', '${_deviceHeading.toInt()}°'),
                _buildInfoBadge('زاوية القبلة', '${_qiblaBearing.toInt()}°'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoBadge(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF121826),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF64748B), fontSize: 11)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
        ],
      ),
    );
  }
}

/// الصفيحة الفلكية الثابتة (تُرسم مرة واحدة وتُعزل عبر RepaintBoundary)
class StaticPlateWidget extends StatelessWidget {
  const StaticPlateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(320, 320),
      painter: StaticPlatePainter(),
    );
  }
}

class StaticPlatePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // خلفية الصفيحة النحاسية العتيقة
    final paintBg = Paint()
      ..color = const Color(0xFF121826)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius - 6, paintBg);

    // حلقات الدوائر الاستوائية ودوائر المقنطرات الثابتة
    final paintRing = Paint()
      ..color = const Color(0xFFD4AF37).withOpacity(0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawCircle(center, radius * 0.75, paintRing);
    canvas.drawCircle(center, radius * 0.50, paintRing);
    canvas.drawCircle(center, radius * 0.25, paintRing);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// رسام الإسطرلاب المصغر المدمج مع مؤشر القبلة
class AstrolabeSensorPainter extends CustomPainter {
  final double heading;
  final double qibla;

  AstrolabeSensorPainter({required this.heading, required this.qibla});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // رسم الإطار الخارجي للإسطرلاب
    final paintRim = Paint()
      ..color = const Color(0xFFD4AF37)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;
    canvas.drawCircle(center, radius - 4, paintRim);

    // مؤشر القبلة الذهبي الثابت للأعلى
    final qiblaPointer = Paint()
      ..color = const Color(0xFF10B981)
      ..style = PaintingStyle.fill;
    
    final path = Path()
      ..moveTo(center.dx, center.dy - radius + 10)
      ..lineTo(center.dx - 8, center.dy - radius + 25)
      ..lineTo(center.dx + 8, center.dy - radius + 25)
      ..close();
    canvas.drawPath(path, qiblaPointer);
  }

  @override
  bool shouldRepaint(covariant AstrolabeSensorPainter oldDelegate) {
    return oldDelegate.heading != heading || oldDelegate.qibla != qibla;
  }
}
