import 'package:drift/drift.dart';
import '../../data/database/app_database.dart';
import '../parsers/wasfaty_sms_parser.dart';

/// Service for atomic ingestion of parsed Wasfaty SMS data into Drift Database.
class WasfatyIngestionService {
  final AppDatabase db;

  WasfatyIngestionService(this.db);

  /// Processes raw SMS body, extracts Wasfaty details, and performs an atomic database transaction.
  Future<bool> processAndIngestSms(String smsBody, {String? nationalId}) async {
    final parsedData = WasfatySmsParser.parseSms(smsBody, nationalId: nationalId);
    if (parsedData == null) return false;

    await db.transaction(() async {
      // 1. Insert or replace prescription in WasfatyPrescriptions table
      final prescriptionId = await db.into(db.wasfatyPrescriptions).insert(
        WasfatyPrescriptionsCompanion.insert(
          prescriptionNumber: parsedData.prescriptionNumber,
          otpCode: Value(parsedData.otpCode),
          nationalIdHash: Value(parsedData.nationalIdHash),
          clinicOrHospitalName: Value(parsedData.clinicName),
          rawSmsContent: parsedData.rawSms,
          processingStatus: const Value('PROCESSED_TO_MEDS'),
          issueDate: Value(DateTime.now()),
        ),
        mode: InsertMode.insertOrReplace,
      );

      // 2. Process extracted drugs, insert/update Medications, and schedule doses
      for (final drug in parsedData.drugs) {
        // Check if drug already exists to avoid duplicates
        final existingMed = await (db.select(db.medications)
              ..where((tbl) => tbl.tradeName.equals(drug.tradeName)))
            .getSingleOrNull();

        int finalMedId;

        if (existingMed != null) {
          // Smart Refill: Increment existing stock with new quantity
          finalMedId = existingMed.id;
          await (db.update(db.medications)..where((tbl) => tbl.id.equals(finalMedId))).write(
            MedicationsCompanion(
              currentStock: Value(existingMed.currentStock + drug.defaultQuantity),
              updatedAt: Value(DateTime.now()),
            ),
          );
        } else {
          // Insert new medication entry into Medications table
          finalMedId = await db.into(db.medications).insert(
            MedicationsCompanion.insert(
              tradeName: drug.tradeName,
              dosageForm: drug.dosageForm,
              strengthValue: drug.strengthValue,
              strengthUnit: drug.strengthUnit,
              currentStock: Value(drug.defaultQuantity),
              lowStockThreshold: const Value(5),
              isCriticalReminder: const Value(false),
            ),
          );

          // Create default schedule linked to Dhuhr (+30 mins)
          final scheduleId = await db.into(db.medicationSchedules).insert(
            MedicationSchedulesCompanion.insert(
              medicationId: finalMedId,
              timingReference: 'DHUHR',
              offsetMinutes: const Value(30),
              doseQuantity: const Value(1.0),
              mealRelation: const Value('AFTER_MEAL'),
              startDate: DateTime.now(),
            ),
          );

          // Generate today's pending dose in DoseLogs
          final todayNoon = DateTime.now();
          await db.into(db.doseLogs).insert(
            DoseLogsCompanion.insert(
              medicationId: finalMedId,
              scheduleId: scheduleId,
              scheduledTime: DateTime(todayNoon.year, todayNoon.month, todayNoon.day, 12, 50),
              status: const Value('PENDING'),
            ),
          );
        }

        // 3. Link prescribed drug to PrescribedItems table
        await db.into(db.prescribedItems).insert(
          PrescribedItemsCompanion.insert(
            prescriptionId: prescriptionId,
            rawDrugText: drug.rawName,
            matchedMedicationId: Value(finalMedId),
            prescribedQuantity: const Value(1),
            durationInDays: const Value(30),
          ),
        );
      }
    });

    return true;
  }
}
