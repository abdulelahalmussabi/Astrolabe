import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:astrolabe_os/data/database/app_database.dart';
import 'package:astrolabe_os/core/math/astrolabe_stereographic.dart';
import 'package:astrolabe_os/core/math/astronomical_prayer_engine.dart';
import 'package:astrolabe_os/core/math/qibla_math.dart';
import 'package:astrolabe_os/core/math/celestial_catalog.dart';
import 'package:astrolabe_os/core/parsers/wasfaty_sms_parser.dart';
import 'package:astrolabe_os/core/parsers/wasfaty_qr_parser.dart';
import 'package:astrolabe_os/core/services/pharmacy_gateway_service.dart';
import 'package:astrolabe_os/core/services/live_activity_service.dart';
import 'package:astrolabe_os/core/services/background_sync_service.dart';
import 'package:astrolabe_os/core/services/android_widget_service.dart';
import 'package:astrolabe_os/core/services/encryption_vault_service.dart';
import 'package:astrolabe_os/features/astrolabe/presentation/controllers/compass_stream_filter.dart';
import 'package:astrolabe_os/features/astrolabe/presentation/screens/delivery_tracking_screen.dart';

void main() {
  group('Astrolabe Stereographic Projection Tests', () {
    final engine = AstrolabeStereographicEngine(latitudeDegrees: 24.7136, plateRadius: 100.0);

    test('Zenith projection maps to center (0, 0)', () {
      final zenith = engine.projectHorizontalToPlanar(90.0, 0.0);
      expect(zenith.x.abs(), lessThan(1e-5));
      expect(zenith.y.abs(), lessThan(1e-5));
    });

    test('Horizon circle radius calculation', () {
      final horizonArc = engine.calculateAlmucantar(0.0);
      expect(horizonArc.radius, greaterThan(0));
      expect(horizonArc.center.y, greaterThan(0));
    });
  });

  group('Astronomical Prayer Time Tests', () {
    test('Calculates valid prayer times for Riyadh coordinates', () {
      final utcNow = DateTime.utc(2026, 8, 19, 12, 0, 0);
      final result = AstronomicalPrayerEngine.calculatePrayerTimes(
        dateUtc: utcNow,
        latitude: 24.7136,
        longitude: 46.6753,
        timeZoneOffsetHours: 3.0,
      );

      expect(result.fajr.isBefore(result.sunrise), isTrue);
      expect(result.sunrise.isBefore(result.dhuhr), isTrue);
      expect(result.dhuhr.isBefore(result.asr), isTrue);
      expect(result.asr.isBefore(result.maghrib), isTrue);
      expect(result.maghrib.isBefore(result.isha), isTrue);
    });

    test('Calculates Sun position (Altitude & Azimuth)', () {
      final utcNow = DateTime.utc(2026, 8, 19, 12, 0, 0);
      final sun = AstronomicalPrayerEngine.getCurrentSunPosition(
        dateTimeUtc: utcNow,
        latitude: 24.7136,
        longitude: 46.6753,
      );

      expect(sun['altitude'], isNotNull);
      expect(sun['azimuth'], isNotNull);
      expect(sun['azimuth']!, greaterThanOrEqualTo(0.0));
      expect(sun['azimuth']!, lessThanOrEqualTo(360.0));
    });
  });

  group('Wasfaty SMS Parser Engine Tests', () {
    test('Parses Arabic Wasfaty SMS with Eastern digits', () {
      const sms = 'عزيزي المستفيد، تم إصدار وصفتك برقم ٢٠٢٦٩٨٤٧١٢ من مركز صحي الملز. كود التحقق: ٤٨٢٩. للمزيد: https://wasfaty.sa/e/2026984712';
      final parsed = WasfatySmsParser.parse(sms);

      expect(parsed.isValid, isTrue);
      expect(parsed.prescriptionNumber, equals('2026984712'));
      expect(parsed.verificationCode, equals('4829'));
      expect(parsed.webUrl, equals('https://wasfaty.sa/e/2026984712'));
    });

    test('Parses English Wasfaty SMS', () {
      const sms = 'Dear patient, your Wasfaty prescription #RX-99482103 has been issued by King Fahd Hospital. Verification Code: 9102.';
      final parsed = WasfatySmsParser.parse(sms);

      expect(parsed.isValid, isTrue);
      expect(parsed.prescriptionNumber, equals('RX-99482103'));
      expect(parsed.verificationCode, equals('9102'));
    });

    test('Parses full Saudi Wasfaty SMS with drug items and SHA-256 hashed National ID', () {
      const sms = '''
عزيزي المستفيد تم إصدار وصفتكم رقم W-84920194 من مركز صحي الروضة برمز تحقق 5920.
الأدوية:
Concor 5mg
Lipitor 20mg
يمكنك التوجه للصيدلية لصرفها أو طلب التوصيل.
''';

      final parsed = WasfatySmsParser.parseSms(sms, nationalId: '1098765432');
      expect(parsed, isNotNull);
      expect(parsed!.prescriptionNumber, equals('W-84920194'));
      expect(parsed.otpCode, equals('5920'));
      expect(parsed.clinicName, equals('مركز صحي الروضة'));
      expect(parsed.nationalIdHash, isNotNull);
      expect(parsed.drugs.length, equals(2));
      expect(parsed.drugs[0].tradeName, equals('Concor'));
      expect(parsed.drugs[0].strengthValue, equals(5.0));
      expect(parsed.drugs[0].strengthUnit, equals('MG'));
      expect(parsed.drugs[1].tradeName, equals('Lipitor'));
      expect(parsed.drugs[1].strengthValue, equals(20.0));
    });
  });

  group('Qibla Bearing Math Tests', () {
    test('Calculates accurate Qibla bearing for Riyadh (~243.8 degrees WSW)', () {
      final qiblaRiyadh = QiblaMath.calculateQiblaBearing(24.7136, 46.6753);
      expect(qiblaRiyadh, greaterThan(235.0));
      expect(qiblaRiyadh, lessThan(250.0));
    });

    test('Calculates accurate Qibla bearing for London (~118.9 degrees ESE)', () {
      final qiblaLondon = QiblaMath.calculateQiblaBearing(51.5074, -0.1278);
      expect(qiblaLondon, greaterThan(110.0));
      expect(qiblaLondon, lessThan(125.0));
    });
  });

  group('Wasfaty QR Parser Tests', () {
    test('Parses Wasfaty official web URL QR with query parameters', () {
      const url = 'https://wasfaty.sa/e/2026984712?id=W-998822&otp=4829';
      final payload = WasfatyQrParser.parse(url);

      expect(payload, isNotNull);
      expect(payload!.prescriptionNumber, equals('W-998822'));
      expect(payload.otpOrToken, equals('4829'));
    });

    test('Parses raw paper prescription QR text', () {
      const rawBarCode = 'WASFATY#RX-88990011';
      final payload = WasfatyQrParser.parse(rawBarCode);

      expect(payload, isNotNull);
      expect(payload!.prescriptionNumber, equals('88990011'));
    });
  });

  group('Pharmacy Gateway Service Tests', () {
    test('Parses PharmacyProviderInfo JSON payload', () {
      final json = {
        'provider_id': 'ALNAHDI',
        'branch_id': 'NAHDI-JED-042',
        'name_ar': 'صيدلية النهدي - فرع الروضة',
        'distance_km': 1.8,
        'estimated_delivery_minutes': 45,
        'delivery_fee': 0.0,
        'supports_wasfaty': true
      };

      final provider = PharmacyProviderInfo.fromJson(json);
      expect(provider.providerId, equals('ALNAHDI'));
      expect(provider.branchId, equals('NAHDI-JED-042'));
      expect(provider.distanceKm, equals(1.8));
      expect(provider.supportsWasfaty, isTrue);
    });
  });

  group('Delivery Tracking Screen Widget Tests', () {
    testWidgets('Renders DeliveryTrackingScreen with correct order reference', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: DeliveryTrackingScreen(
            orderReference: 'ORD-2026-NAH-9921',
            pharmacyName: 'صيدلية النهدي - فرع الروضة',
            currentStage: DeliveryStage.outForDelivery,
          ),
        ),
      );

      expect(find.text('تتبع شحنة الأدوية'), findsOneWidget);
      expect(find.text('رقم الطلب: ORD-2026-NAH-9921'), findsOneWidget);
      expect(find.text('أحمد السالم'), findsOneWidget);
      expect(find.text('مراحل توصيل الطلب'), findsOneWidget);
    });
  });

  group('Celestial Catalog & AR Tests', () {
    test('Contains historic Arab-Islamic astrolabe stars', () {
      final stars = CelestialCatalog.historicStars;
      expect(stars, isNotEmpty);
      expect(stars.length, equals(6));

      final vega = stars.firstWhere((s) => s.englishName == 'Vega');
      expect(vega.arabicName, equals('النسر الواقع'));
      expect(vega.rightAscensionHours, equals(18.615));
      expect(vega.declinationDeg, equals(38.78));
    });
  });

  group('Live Activity & Dynamic Island Service Tests', () {
    test('Constructs MethodChannel payload correctly without errors', () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      
      final nextPrayer = DateTime.now().add(const Duration(hours: 1));
      final success = await LiveActivityService.startLiveActivity(
        locationName: 'مكة المكرمة',
        hijriDate: '23 صفر 1448',
        prayerName: 'الظهر',
        prayerTime: nextPrayer,
        progress: 0.65,
        medName: 'كونكور',
        medDose: '5mg',
        isMedDue: false,
      );

      expect(success, isFalse);
    });
  });

  group('Background Sync Engine Tests', () {
    test('Executes full offline sync and updates database & notifications', () async {
      final db = AppDatabase(NativeDatabase.memory());
      await db.into(db.userLocations).insert(
        UserLocationsCompanion.insert(
          name: 'مكة المكرمة',
          latitude: 21.4225,
          longitude: 39.8262,
          isActive: const Value(true),
        ),
      );

      final syncEngine = BackgroundSyncEngine(db: db);
      final result = await syncEngine.executeFullSync();
      expect(result, isTrue);
      await db.close();
    });
  });

  group('Android Glance Widget Service Tests', () {
    test('Constructs Android Glance Widget MethodChannel payload correctly', () async {
      final success = await AndroidWidgetService.updateWidgetData(
        prayerName: 'الظهر',
        prayerTime: '12:22 م',
        progress: 0.45,
        hijriDate: '23 صفر 1448',
        medName: 'كونكور',
        medDose: '5mg',
        isMedDue: false,
      );

      expect(success, isFalse);
    });
  });

  group('SQLCipher 256-bit Encryption Vault Tests', () {
    test('Retrieves or generates 256-bit database encryption key', () async {
      final key = await EncryptionVaultService.getOrCreateDatabaseKey();
      expect(key, isNotEmpty);
      expect(key.length, greaterThanOrEqualTo(16));
    });
  });

  group('Compass Deadband Filter Tests', () {
    test('Filters angular jitter smaller than threshold', () async {
      final controller = StreamController<CompassEvent>();
      final filteredStream = controller.stream.filterAngularJitter(thresholdDegrees: 0.75);

      final outputs = <double>[];
      final sub = filteredStream.listen(outputs.add);

      controller.add(CompassEvent.fromList([100.0, 1.0, 1.0]));
      controller.add(CompassEvent.fromList([100.2, 1.0, 1.0])); // ignored (<0.75)
      controller.add(CompassEvent.fromList([101.0, 1.0, 1.0])); // emitted (>=0.75)

      await Future.delayed(const Duration(milliseconds: 50));
      expect(outputs, equals([100.0, 101.0]));

      await sub.cancel();
      await controller.close();
    });
  });
}
