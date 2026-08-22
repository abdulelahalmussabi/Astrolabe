import 'dart:convert';
import 'package:crypto/crypto.dart';

class ParsedDrugItem {
  final String rawName;
  final String tradeName;
  final double strengthValue;
  final String strengthUnit;
  final String dosageForm;
  final int defaultQuantity;

  ParsedDrugItem({
    required this.rawName,
    required this.tradeName,
    required this.strengthValue,
    required this.strengthUnit,
    required this.dosageForm,
    this.defaultQuantity = 30, // افتراضياً عبوة شهرية
  });
}

class WasfatyParsedData {
  final String prescriptionNumber;
  final String? otpCode;
  final String? clinicName;
  final String? nationalIdHash;
  final String rawSms;
  final List<ParsedDrugItem> drugs;

  WasfatyParsedData({
    required this.prescriptionNumber,
    this.otpCode,
    this.clinicName,
    this.nationalIdHash,
    required this.rawSms,
    required this.drugs,
  });
}

class ParsedWasfatySms {
  final String prescriptionNumber;
  final String? verificationCode;
  final String? providerName;
  final String? webUrl;
  final bool isValid;

  ParsedWasfatySms({
    required this.prescriptionNumber,
    this.verificationCode,
    this.providerName,
    this.webUrl,
    required this.isValid,
  });

  @override
  String toString() {
    return 'ParsedWasfatySms(rxNumber: $prescriptionNumber, code: $verificationCode, provider: $providerName, url: $webUrl, valid: $isValid)';
  }
}

/// Wasfaty (وصفاتي) E-Prescription SMS Parser Engine
/// 
/// Extracts prescription numbers, verification/pickup codes, health center/pharmacy names,
/// and prescribed drug items with dosage strengths from Saudi Arabian SMS messages.
class WasfatySmsParser {
  // أنماط التعابير النمطية لرسائل وصفتي المختلفة
  static final RegExp _rxPrescriptionId = RegExp(
    r'(?:رقم\s*الوصفة|الوصفة\s*رقم|وصفتكم|وصفتك|الوصفة|وصفة|prescription\s*#?|RX[-_]?)(?:\s*(?:برقم|رقم|#|:))?\s*[:#\-]?\s*([A-Za-z0-9\-]{6,16})',
    caseSensitive: false,
  );

  static final RegExp _rxOtp = RegExp(
    r'(?:برمز|رمز|كود|OTP|code)(?:\s*(?:ال)?(?:تحقق|تأكيد|صرف|استلام))?\s*[:#\-]?\s*(\d{4,6})',
    caseSensitive: false,
  );

  static final RegExp _rxClinic = RegExp(
    r'(?:من\s+)?((?:مركز(?:\s+صحي)?|مستشفى|مجمع(?:\s+طبي)?|عيادة|صيدلية)\s+[\u0600-\u06FF\s]+?)(?=\s*(?:برمز|رمز|كود|رقم|https|\.|\n|$))',
    caseSensitive: false,
  );

  static final RegExp _rxDrugPattern = RegExp(
    r'([A-Za-z\u0600-\u06FF\s\-]{3,30})\s+(\d+(?:\.\d+)?)\s*(mg|mcg|g|ml|ملغ|ملجم|جم|مل)',
    caseSensitive: false,
  );

  /// Converts Eastern Arabic numerals (٠١٢٣٤٥٦٧٨٩) to Western Arabic (0123456789)
  static String normalizeArabicNumerals(String input) {
    const easternDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    const westernDigits = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];

    String output = input;
    for (int i = 0; i < 10; i++) {
      output = output.replaceAll(easternDigits[i], westernDigits[i]);
    }
    return output;
  }

  /// دالة المعالجة واستخراج الكيان المكتمل
  static WasfatyParsedData? parseSms(String smsBody, {String? nationalId}) {
    if (!smsBody.contains('وصفت') && !smsBody.contains('Wasfaty') && !smsBody.contains('wasfaty')) {
      return null; // الرسالة ليست من منظومة وصفتي
    }

    final normalized = normalizeArabicNumerals(smsBody);

    // 1. استخراج رقم الوصفة
    final matchId = _rxPrescriptionId.firstMatch(normalized);
    if (matchId == null) return null;
    final prescriptionId = matchId.group(1)!.trim();

    // 2. استخراج رمز التحقق
    final matchOtp = _rxOtp.firstMatch(normalized);
    final otpCode = matchOtp?.group(1)?.trim();

    // 3. استخراج اسم المنشأة الصحية
    final matchClinic = _rxClinic.firstMatch(normalized);
    final clinicName = matchClinic?.group(1)?.trim();

    // 4. تشفير الهوية الوطنية لحماية الخصوصية (SHA-256)
    String? idHash;
    if (nationalId != null && nationalId.isNotEmpty) {
      idHash = sha256.convert(utf8.encode(nationalId)).toString();
    }

    // 5. استخراج الأدوية إن كانت مذكورة بالرسالة
    final List<ParsedDrugItem> drugs = [];
    final drugMatches = _rxDrugPattern.allMatches(normalized);

    for (final m in drugMatches) {
      final name = m.group(1)!.trim();
      final strength = double.tryParse(m.group(2)!) ?? 0.0;
      final rawUnit = m.group(3)!.toLowerCase();

      String unit = 'MG';
      if (rawUnit == 'ml' || rawUnit == 'مل') {
        unit = 'ML';
      } else if (rawUnit == 'mcg') {
        unit = 'MCG';
      } else if (rawUnit == 'g' || rawUnit == 'جم') {
        unit = 'G';
      }

      final form = (unit == 'ML') ? 'SYRUP' : 'TABLET';

      drugs.add(
        ParsedDrugItem(
          rawName: m.group(0)!,
          tradeName: name,
          strengthValue: strength,
          strengthUnit: unit,
          dosageForm: form,
        ),
      );
    }

    return WasfatyParsedData(
      prescriptionNumber: prescriptionId,
      otpCode: otpCode,
      clinicName: clinicName,
      nationalIdHash: idHash,
      rawSms: smsBody,
      drugs: drugs,
    );
  }

  /// Compatibility wrapper for quick SMS parsing
  static ParsedWasfatySms parse(String rawSmsText) {
    final parsed = parseSms(rawSmsText);
    if (parsed == null) {
      return ParsedWasfatySms(prescriptionNumber: '', isValid: false);
    }

    final urlRegex = RegExp(r'https?:\/\/(?:www\.)?wasfaty\.sa\/[^\s]+');
    final urlMatch = urlRegex.firstMatch(rawSmsText);

    return ParsedWasfatySms(
      prescriptionNumber: parsed.prescriptionNumber,
      verificationCode: parsed.otpCode,
      providerName: parsed.clinicName,
      webUrl: urlMatch?.group(0),
      isValid: true,
    );
  }
}
