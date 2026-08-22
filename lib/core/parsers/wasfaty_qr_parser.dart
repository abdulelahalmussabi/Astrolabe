class WasfatyQrPayload {
  final String prescriptionNumber;
  final String? otpOrToken;
  final String? clinicName;
  final String rawContent;

  WasfatyQrPayload({
    required this.prescriptionNumber,
    this.otpOrToken,
    this.clinicName,
    required this.rawContent,
  });
}

class WasfatyQrParser {
  /// تحليل النص المستخرج من كاميرا الماسح الضوئي
  static WasfatyQrPayload? parse(String rawData) {
    if (rawData.isEmpty) return null;

    // 1. إذا كان الـ QR عبارة عن رابط ويب رسمي (URL)
    if (rawData.startsWith('http://') || rawData.startsWith('https://')) {
      final uri = Uri.tryParse(rawData);
      if (uri != null) {
        // استخراج المعاملات من الرابط: مثل ?id=W-123456&token=8921
        final id = uri.queryParameters['id'] ?? 
                   uri.queryParameters['rx'] ?? 
                   uri.pathSegments.lastWhere((s) => s.isNotEmpty, orElse: () => '');
        
        final token = uri.queryParameters['otp'] ?? uri.queryParameters['token'];

        if (id.isNotEmpty) {
          return WasfatyQrPayload(
            prescriptionNumber: id,
            otpOrToken: token,
            rawContent: rawData,
          );
        }
      }
    }

    // 2. إذا كان الـ QR عبارة عن نص خام أو JSON
    final rxPattern = RegExp(r'(?:WASFATY|RX|W)?\s*[:#\-]?\s*(?:RX|W)?\s*[:#\-]?\s*([A-Za-z0-9]{6,16})', caseSensitive: false);
    final match = rxPattern.firstMatch(rawData);

    if (match != null) {
      final rxNo = match.group(1)!;
      if (rxNo.isNotEmpty) {
        return WasfatyQrPayload(
          prescriptionNumber: rxNo,
          rawContent: rawData,
        );
      }
    }

    return null;
  }
}
