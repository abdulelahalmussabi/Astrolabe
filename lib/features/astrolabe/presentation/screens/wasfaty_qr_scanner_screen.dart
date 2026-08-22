import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../../../data/database/app_database.dart';
import '../../../../core/services/wasfaty_ingestion_service.dart';
import '../../../../core/parsers/wasfaty_qr_parser.dart';

class WasfatyQrScannerScreen extends StatefulWidget {
  final AppDatabase db;

  const WasfatyQrScannerScreen({super.key, required this.db});

  @override
  State<WasfatyQrScannerScreen> createState() => _WasfatyQrScannerScreenState();
}

class _WasfatyQrScannerScreenState extends State<WasfatyQrScannerScreen> {
  final MobileScannerController _cameraController = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    facing: CameraFacing.back,
    torchEnabled: false,
  );

  bool _isProcessing = false;

  @override
  void dispose() {
    _cameraController.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) async {
    if (_isProcessing) return;

    final List<Barcode> barcodes = capture.barcodes;
    for (final barcode in barcodes) {
      final String? rawValue = barcode.rawValue;
      if (rawValue == null || rawValue.isEmpty) continue;

      final parsedPayload = WasfatyQrParser.parse(rawValue);
      if (parsedPayload != null) {
        setState(() => _isProcessing = true);
        HapticFeedback.heavyImpact(); // اهتزاز فيزيائي قوي عند نجاح القراءة

        await _saveScannedPrescription(parsedPayload);
        break;
      }
    }
  }

  Future<void> _saveScannedPrescription(WasfatyQrPayload payload) async {
    final ingestionService = WasfatyIngestionService(widget.db);

    // بناء نص معياري لإدراجه في محرك وصفتي وقاعدة البيانات
    final pseudoSms = 'تم مسح وصفة وصفتكم برقم ${payload.prescriptionNumber} رمز ${payload.otpOrToken ?? "0000"} من الماسح الضوئي.';
    final success = await ingestionService.processAndIngestSms(pseudoSms);

    if (mounted) {
      if (success) {
        _showSuccessBottomSheet(payload);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تعذر إدراج بيانات الوصفة، يرجى المحاولة مرة أخرى'),
            backgroundColor: Color(0xFFEF4444),
          ),
        );
        setState(() => _isProcessing = false);
      }
    }
  }

  void _showSuccessBottomSheet(WasfatyQrPayload payload) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF121826),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 48,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFF64748B),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              const Icon(Icons.check_circle, color: Color(0xFF10B981), size: 48),
              const SizedBox(height: 12),
              const Text(
                'تمت قراءة وصفة وصفتي بنجاح',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(
                'رقم الوصفة: ${payload.prescriptionNumber}',
                style: const TextStyle(fontSize: 14, color: Color(0xFFD4AF37), fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD4AF37),
                    foregroundColor: const Color(0xFF0A0E17),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    Navigator.pop(context); // إغلاق النافذة
                    Navigator.pop(context); // العودة للشاشة الرئيسية
                  },
                  child: const Text('عرض الأدوية في الجدول اليومي', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        );
      },
    ).whenComplete(() {
      if (mounted) setState(() => _isProcessing = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final scanBoxSize = size.width * 0.72;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('مسح كود وصفة وصفتي', style: TextStyle(fontSize: 16, color: Colors.white)),
        actions: [
          IconButton(
            icon: ValueListenableBuilder<TorchState>(
              valueListenable: _cameraController.torchState,
              builder: (context, state, child) {
                return Icon(
                  state == TorchState.on ? Icons.flash_on : Icons.flash_off,
                  color: const Color(0xFFD4AF37),
                );
              },
            ),
            onPressed: () => _cameraController.toggleTorch(),
          ),
        ],
      ),
      body: Stack(
        children: [
          // 1. بث الكاميرا المباشر
          MobileScanner(
            controller: _cameraController,
            onDetect: _onDetect,
          ),

          // 2. طبقة التعتيم مع إطار التوجيه الفلكي المذهب
          CustomPaint(
            size: Size(size.width, size.height),
            painter: AstrolabeScannerOverlayPainter(scanBoxSize: scanBoxSize),
          ),

          // 3. التوجيهات النصية السفلية
          Positioned(
            bottom: 60,
            left: 24,
            right: 24,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF121826).withOpacity(0.85),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.3)),
              ),
              child: Row(
                children: const [
                  Icon(Icons.qr_code_scanner, color: Color(0xFFD4AF37), size: 24),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'وجّه الكاميرا نحو رمز الـ QR المطبوع على الوصفة الورقية لحفظ أدويتها تلقائياً.',
                      style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// رسام إطار المسح الضوئي بنقوش هندسية مستوحاة من الإسطرلاب
class AstrolabeScannerOverlayPainter extends CustomPainter {
  final double scanBoxSize;

  AstrolabeScannerOverlayPainter({required this.scanBoxSize});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2 - 40);
    final rect = Rect.fromCenter(center: center, width: scanBoxSize, height: scanBoxSize);

    // تظليل الخلفية المحيطة بنافذة المسح
    final backgroundPath = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
      ..addRRect(RRect.fromRectAndRadius(rect, const Radius.circular(16)))
      ..fillType = PathFillType.evenOdd;

    canvas.drawPath(
      backgroundPath,
      Paint()..color = Colors.black.withOpacity(0.65),
    );

    // رسم زوايا الإطار المذهبة بنمط الإسطرلاب
    final cornerPaint = Paint()
      ..color = const Color(0xFFD4AF37)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5;

    const cornerLength = 28.0;

    // الزاوية العلوية اليسرى
    canvas.drawPath(
      Path()
        ..moveTo(rect.left, rect.top + cornerLength)
        ..lineTo(rect.left, rect.top)
        ..lineTo(rect.left + cornerLength, rect.top),
      cornerPaint,
    );

    // الزاوية العلوية اليمنى
    canvas.drawPath(
      Path()
        ..moveTo(rect.right - cornerLength, rect.top)
        ..lineTo(rect.right, rect.top)
        ..lineTo(rect.right, rect.top + cornerLength),
      cornerPaint,
    );

    // الزاوية السفلية اليسرى
    canvas.drawPath(
      Path()
        ..moveTo(rect.left, rect.bottom - cornerLength)
        ..lineTo(rect.left, rect.bottom)
        ..lineTo(rect.left + cornerLength, rect.bottom),
      cornerPaint,
    );

    // الزاوية السفلية اليمنى
    canvas.drawPath(
      Path()
        ..moveTo(rect.right - cornerLength, rect.bottom)
        ..lineTo(rect.right, rect.bottom)
        ..lineTo(rect.right, rect.bottom - cornerLength),
      cornerPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
