import 'package:drift/drift.dart';

// ==========================================
// 1. CELESTIAL & LOCATION DOMAIN
// ==========================================

@DataClassName('UserLocationData')
class UserLocations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  RealColumn get altitude => real().withDefault(const Constant(0.0))();
  TextColumn get timezone => text().withDefault(const Constant('Asia/Riyadh'))();
  TextColumn get calculationMethod => text().withDefault(const Constant('UMM_AL_QURA'))();
  TextColumn get asrJuristic => text().withDefault(const Constant('STANDARD'))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('PrayerTimesCacheData')
class PrayerTimesCache extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get locationId => integer().references(UserLocations, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get dateGregorian => dateTime()();
  DateTimeColumn get fajrTime => dateTime()();
  DateTimeColumn get shurooqTime => dateTime()();
  DateTimeColumn get dhuhrTime => dateTime()();
  DateTimeColumn get asrTime => dateTime()();
  DateTimeColumn get maghribTime => dateTime()();
  DateTimeColumn get ishaTime => dateTime()();
  DateTimeColumn get qiyamLastThird => dateTime()();
  DateTimeColumn get solarNoon => dateTime()();
  RealColumn get qiblaAngle => real()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

// ==========================================
// 2. ISLAMIC CALENDAR & OBSERVANCES DOMAIN
// ==========================================

@DataClassName('HijriCalendarDayData')
class HijriCalendarDays extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get gregorianDate => dateTime().unique()();
  IntColumn get hijriYear => integer()();
  IntColumn get hijriMonth => integer()();
  IntColumn get hijriDay => integer()();
  TextColumn get moonPhaseCode => text()();
  RealColumn get moonIlluminationPercent => real().nullable()();
  BoolColumn get isSightVerified => boolean().withDefault(const Constant(false))();
}

@DataClassName('IslamicEventData')
class IslamicEvents extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get titleAr => text()();
  TextColumn get titleEn => text()();
  TextColumn get eventType => text()(); // MANDATORY_FASTING, VOLUNTARY_FASTING, EID, SEASONAL_PRAYER
  IntColumn get hijriMonth => integer()();
  IntColumn get hijriDay => integer()();
  IntColumn get durationDays => integer().withDefault(const Constant(1))();
  IntColumn get leadNotificationHours => integer().withDefault(const Constant(24))();
  TextColumn get description => text().nullable()();
  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();
}

@DataClassName('UserFastingLogData')
class UserFastingLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get gregorianDate => dateTime()();
  IntColumn get eventId => integer().nullable().references(IslamicEvents, #id, onDelete: KeyAction.setNull)();
  TextColumn get fastingType => text()(); // RAMADAN, ASHURA, TASUA, ARAFAH, WHITE_DAYS, MON_THU
  TextColumn get status => text().withDefault(const Constant('PLANNED'))(); // PLANNED, COMPLETED, BROKEN
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

// ==========================================
// 3. MEDICATIONS & DOSING DOMAIN
// ==========================================

@DataClassName('MedicationData')
class Medications extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get tradeName => text().withLength(min: 1, max: 150)();
  TextColumn get genericName => text().nullable()();
  TextColumn get dosageForm => text()(); // TABLET, CAPSULE, SYRUP, etc.
  RealColumn get strengthValue => real()();
  TextColumn get strengthUnit => text()(); // MG, ML, etc.
  IntColumn get currentStock => integer().withDefault(const Constant(0))();
  IntColumn get lowStockThreshold => integer().withDefault(const Constant(5))();
  BoolColumn get isCriticalReminder => boolean().withDefault(const Constant(false))();
  TextColumn get instructions => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('MedicationScheduleData')
class MedicationSchedules extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get medicationId => integer().references(Medications, #id, onDelete: KeyAction.cascade)();
  TextColumn get timingReference => text()(); // FAJR, DHUHR, EXACT_TIME, etc.
  IntColumn get offsetMinutes => integer().withDefault(const Constant(0))();
  TextColumn get exactTimeFallback => text().nullable()();
  IntColumn get daysOfWeekBitmask => integer().withDefault(const Constant(127))();
  RealColumn get doseQuantity => real().withDefault(const Constant(1.0))();
  TextColumn get mealRelation => text().withDefault(const Constant('NONE'))();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
}

@DataClassName('DoseLogData')
class DoseLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get medicationId => integer().references(Medications, #id, onDelete: KeyAction.cascade)();
  IntColumn get scheduleId => integer().references(MedicationSchedules, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get scheduledTime => dateTime()();
  DateTimeColumn get actualTime => dateTime().nullable()();
  TextColumn get status => text().withDefault(const Constant('PENDING'))(); // PENDING, TAKEN, SNOOZED, SKIPPED, MISSED
  IntColumn get snoozeCount => integer().withDefault(const Constant(0))();
  TextColumn get notes => text().nullable()();
}

// ==========================================
// 4. WASFATY GATEWAY & PHARMACY DOMAIN
// ==========================================

@DataClassName('WasfatyPrescriptionData')
class WasfatyPrescriptions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get prescriptionNumber => text().unique()();
  TextColumn get otpCode => text().nullable()();
  TextColumn get nationalIdHash => text().nullable()();
  TextColumn get clinicOrHospitalName => text().nullable()();
  TextColumn get doctorName => text().nullable()();
  DateTimeColumn get issueDate => dateTime().nullable()();
  DateTimeColumn get expiryDate => dateTime().nullable()();
  TextColumn get rawSmsContent => text()();
  TextColumn get processingStatus => text().withDefault(const Constant('RAW_PARSED'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('PrescribedItemData')
class PrescribedItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get prescriptionId => integer().references(WasfatyPrescriptions, #id, onDelete: KeyAction.cascade)();
  TextColumn get rawDrugText => text()();
  IntColumn get matchedMedicationId => integer().nullable().references(Medications, #id, onDelete: KeyAction.setNull)();
  IntColumn get prescribedQuantity => integer().withDefault(const Constant(1))();
  IntColumn get durationInDays => integer().nullable()();
  TextColumn get dosageInstructions => text().nullable()();
}

@DataClassName('PharmacyOrderData')
class PharmacyOrders extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get prescriptionId => integer().references(WasfatyPrescriptions, #id, onDelete: KeyAction.restrict)();
  TextColumn get pharmacyProvider => text()(); // ALNAHDI, ALDAWAA, ORANGE, OTHER
  TextColumn get orderReferenceNumber => text().nullable().unique()();
  TextColumn get orderStatus => text().withDefault(const Constant('DRAFT'))();
  RealColumn get deliveryLatitude => real().nullable()();
  RealColumn get deliveryLongitude => real().nullable()();
  TextColumn get deliveryAddressText => text().nullable()();
  DateTimeColumn get estimatedDeliveryTime => dateTime().nullable()();
  TextColumn get trackingUrl => text().nullable()();
  RealColumn get totalDeliveryFee => real().withDefault(const Constant(0.0))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// ==========================================
// 5. CIRCADIAN HEALTH DOMAIN
// ==========================================

@DataClassName('HealthReminderConfigData')
class HealthRemindersConfig extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get reminderType => text().unique()(); // MORNING_SUN_WALK, POST_ASR_WALK, NIGHT_HYDRATION
  TextColumn get solarTriggerEvent => text()(); // POST_SUNRISE, PRE_SUNSET, POST_MAGHRIB
  IntColumn get offsetMinutes => integer().withDefault(const Constant(20))();
  IntColumn get targetDurationMinutes => integer().withDefault(const Constant(30))();
  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();
  TextColumn get customMessage => text().nullable()();
}

@DataClassName('CircadianActivityLogData')
class CircadianActivityLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get logDate => dateTime().unique()();
  IntColumn get totalSteps => integer().withDefault(const Constant(0))();
  RealColumn get distanceMeters => real().withDefault(const Constant(0.0))();
  IntColumn get morningSunWalkMinutes => integer().withDefault(const Constant(0))();
  IntColumn get eveningWalkMinutes => integer().withDefault(const Constant(0))();
  IntColumn get targetSteps => integer().withDefault(const Constant(8000))();
  BoolColumn get goalCompleted => boolean().withDefault(const Constant(false))();
  TextColumn get syncedSource => text().withDefault(const Constant('DEVICE_SENSORS'))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
