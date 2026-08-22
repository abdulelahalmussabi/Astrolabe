import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'tables.dart';
import 'encrypted_db_connection.dart';

part 'app_database.g.dart';

class UpcomingDoseItem {
  final DoseLogData log;
  final MedicationData medication;
  final MedicationScheduleData schedule;

  UpcomingDoseItem({
    required this.log,
    required this.medication,
    required this.schedule,
  });
}

@DriftDatabase(tables: [
  UserLocations,
  PrayerTimesCache,
  HijriCalendarDays,
  IslamicEvents,
  UserFastingLogs,
  Medications,
  MedicationSchedules,
  DoseLogs,
  WasfatyPrescriptions,
  PrescribedItems,
  PharmacyOrders,
  HealthRemindersConfig,
  CircadianActivityLogs,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? e]) : super(e ?? openEncryptedConnection());

  @override
  int get schemaVersion => 1;

  // --- 1. Reactive Stream for Today's Pending Upcoming Doses ---
  Stream<List<UpcomingDoseItem>> watchTodayUpcomingDoses() {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    final query = select(doseLogs).join([
      innerJoin(medications, medications.id.equalsExp(doseLogs.medicationId)),
      innerJoin(medicationSchedules, medicationSchedules.id.equalsExp(doseLogs.scheduleId)),
    ])
      ..where(doseLogs.status.equals('PENDING'))
      ..where(doseLogs.scheduledTime.isBetweenValues(startOfDay, endOfDay))
      ..orderBy([OrderingTerm.asc(doseLogs.scheduledTime)]);

    return query.watch().map((rows) {
      return rows.map((row) {
        return UpcomingDoseItem(
          log: row.readTable(doseLogs),
          medication: row.readTable(medications),
          schedule: row.readTable(medicationSchedules),
        );
      }).toList();
    });
  }

  // --- 2. Atomic Transaction: Confirm Dose & Auto-Deduct Medication Stock ---
  Future<void> markDoseAsTaken({
    required int doseLogId,
    required int medicationId,
    required double quantityToDeduct,
  }) {
    return transaction(() async {
      // Step A: Update dose log status to TAKEN & log actual time
      await (update(doseLogs)..where((tbl) => tbl.id.equals(doseLogId))).write(
        DoseLogsCompanion(
          status: const Value('TAKEN'),
          actualTime: Value(DateTime.now()),
        ),
      );

      // Step B: Fetch current medication stock
      final med = await (select(medications)..where((tbl) => tbl.id.equals(medicationId))).getSingle();
      final newStock = (med.currentStock - quantityToDeduct.toInt()).clamp(0, 999999);

      // Step C: Update medication stock count
      await (update(medications)..where((tbl) => tbl.id.equals(medicationId))).write(
        MedicationsCompanion(
          currentStock: Value(newStock),
        ),
      );
    });
  }

  // --- 3. Seed Sample Medication Data ---
  Future<void> seedSampleMedication() async {
    final count = await select(medications).get();
    if (count.isEmpty) {
      final medId = await into(medications).insert(
        MedicationsCompanion.insert(
          tradeName: 'كونكور (Concor)',
          dosageForm: 'TABLET',
          strengthValue: 5.0,
          strengthUnit: 'MG',
          currentStock: const Value(28),
          lowStockThreshold: const Value(5),
        ),
      );

      final scheduleId = await into(medicationSchedules).insert(
        MedicationSchedulesCompanion.insert(
          medicationId: medId,
          timingReference: 'DHUHR',
          offsetMinutes: const Value(30),
          doseQuantity: const Value(1.0),
          startDate: DateTime.now(),
        ),
      );

      await into(doseLogs).insert(
        DoseLogsCompanion.insert(
          medicationId: medId,
          scheduleId: scheduleId,
          scheduledTime: DateTime.now().add(const Duration(minutes: 45)),
          status: const Value('PENDING'),
        ),
      );
    }
  }

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      
      // Inject Automated Database Triggers
      await customStatement('''
        CREATE TRIGGER IF NOT EXISTS trg_deduct_medication_stock
        AFTER UPDATE OF status ON dose_logs
        WHEN NEW.status = 'TAKEN' AND OLD.status != 'TAKEN'
        BEGIN
            UPDATE medications 
            SET current_stock = MAX(0, current_stock - (
                SELECT dose_quantity FROM medication_schedules WHERE id = NEW.schedule_id
            )),
            updated_at = CURRENT_TIMESTAMP
            WHERE id = NEW.medication_id;
        END;
      ''');

      await customStatement('''
        CREATE TRIGGER IF NOT EXISTS trg_update_medication_timestamp
        AFTER UPDATE ON medications
        BEGIN
            UPDATE medications SET updated_at = CURRENT_TIMESTAMP WHERE id = NEW.id;
        END;
      ''');

      await customStatement('''
        CREATE TRIGGER IF NOT EXISTS trg_update_pharmacy_orders_timestamp
        AFTER UPDATE ON pharmacy_orders
        BEGIN
            UPDATE pharmacy_orders SET updated_at = CURRENT_TIMESTAMP WHERE id = NEW.id;
        END;
      ''');

      // Inject Islamic & Circadian Seed Data
      await batch((b) {
        b.insertAll(islamicEvents, [
          IslamicEventsCompanion.insert(
            id: const Value(1),
            titleAr: 'صيام يوم تاسوعاء',
            titleEn: "Tasu'a Fasting",
            eventType: 'VOLUNTARY_FASTING',
            hijriMonth: 1,
            hijriDay: 9,
            durationDays: const Value(1),
            leadNotificationHours: const Value(24),
            description: const Value('استحباب صيام اليوم التاسع من محرم مع عاشوراء'),
          ),
          IslamicEventsCompanion.insert(
            id: const Value(2),
            titleAr: 'صيام يوم عاشوراء',
            titleEn: 'Ashura Fasting',
            eventType: 'VOLUNTARY_FASTING',
            hijriMonth: 1,
            hijriDay: 10,
            durationDays: const Value(1),
            leadNotificationHours: const Value(24),
            description: const Value('صيام يوم عاشوراء يكفر السنة الماضية'),
          ),
          IslamicEventsCompanion.insert(
            id: const Value(3),
            titleAr: 'بداية شهر رمضان المبارك',
            titleEn: 'Start of Ramadan',
            eventType: 'MANDATORY_FASTING',
            hijriMonth: 9,
            hijriDay: 1,
            durationDays: const Value(30),
            leadNotificationHours: const Value(48),
            description: const Value('شهر الصيام والقيام وتلاوة القرآن'),
          ),
        ]);

        b.insertAll(healthRemindersConfig, [
          HealthRemindersConfigCompanion.insert(
            id: const Value(1),
            reminderType: 'MORNING_SUN_WALK',
            solarTriggerEvent: 'POST_SUNRISE',
            offsetMinutes: const Value(25),
            targetDurationMinutes: const Value(20),
            customMessage: const Value('أشرقت الشمس؛ وقت مثالي لمشي خفيف والتعرض لضوء الصباح الطبيعي.'),
          ),
        ]);
      });
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'astrolabe_os.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
