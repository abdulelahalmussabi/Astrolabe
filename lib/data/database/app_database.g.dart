// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UserLocationsTable extends UserLocations
    with TableInfo<$UserLocationsTable, UserLocationData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserLocationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _latitudeMeta =
      const VerificationMeta('latitude');
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
      'latitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _longitudeMeta =
      const VerificationMeta('longitude');
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
      'longitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _altitudeMeta =
      const VerificationMeta('altitude');
  @override
  late final GeneratedColumn<double> altitude = GeneratedColumn<double>(
      'altitude', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _timezoneMeta =
      const VerificationMeta('timezone');
  @override
  late final GeneratedColumn<String> timezone = GeneratedColumn<String>(
      'timezone', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('Asia/Riyadh'));
  static const VerificationMeta _calculationMethodMeta =
      const VerificationMeta('calculationMethod');
  @override
  late final GeneratedColumn<String> calculationMethod =
      GeneratedColumn<String>('calculation_method', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('UMM_AL_QURA'));
  static const VerificationMeta _asrJuristicMeta =
      const VerificationMeta('asrJuristic');
  @override
  late final GeneratedColumn<String> asrJuristic = GeneratedColumn<String>(
      'asr_juristic', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('STANDARD'));
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        latitude,
        longitude,
        altitude,
        timezone,
        calculationMethod,
        asrJuristic,
        isActive,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_locations';
  @override
  VerificationContext validateIntegrity(Insertable<UserLocationData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(_latitudeMeta,
          latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta));
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(_longitudeMeta,
          longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta));
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('altitude')) {
      context.handle(_altitudeMeta,
          altitude.isAcceptableOrUnknown(data['altitude']!, _altitudeMeta));
    }
    if (data.containsKey('timezone')) {
      context.handle(_timezoneMeta,
          timezone.isAcceptableOrUnknown(data['timezone']!, _timezoneMeta));
    }
    if (data.containsKey('calculation_method')) {
      context.handle(
          _calculationMethodMeta,
          calculationMethod.isAcceptableOrUnknown(
              data['calculation_method']!, _calculationMethodMeta));
    }
    if (data.containsKey('asr_juristic')) {
      context.handle(
          _asrJuristicMeta,
          asrJuristic.isAcceptableOrUnknown(
              data['asr_juristic']!, _asrJuristicMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserLocationData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserLocationData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude'])!,
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude'])!,
      altitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}altitude'])!,
      timezone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}timezone'])!,
      calculationMethod: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}calculation_method'])!,
      asrJuristic: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}asr_juristic'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $UserLocationsTable createAlias(String alias) {
    return $UserLocationsTable(attachedDatabase, alias);
  }
}

class UserLocationData extends DataClass
    implements Insertable<UserLocationData> {
  final int id;
  final String name;
  final double latitude;
  final double longitude;
  final double altitude;
  final String timezone;
  final String calculationMethod;
  final String asrJuristic;
  final bool isActive;
  final DateTime createdAt;
  const UserLocationData(
      {required this.id,
      required this.name,
      required this.latitude,
      required this.longitude,
      required this.altitude,
      required this.timezone,
      required this.calculationMethod,
      required this.asrJuristic,
      required this.isActive,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['altitude'] = Variable<double>(altitude);
    map['timezone'] = Variable<String>(timezone);
    map['calculation_method'] = Variable<String>(calculationMethod);
    map['asr_juristic'] = Variable<String>(asrJuristic);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  UserLocationsCompanion toCompanion(bool nullToAbsent) {
    return UserLocationsCompanion(
      id: Value(id),
      name: Value(name),
      latitude: Value(latitude),
      longitude: Value(longitude),
      altitude: Value(altitude),
      timezone: Value(timezone),
      calculationMethod: Value(calculationMethod),
      asrJuristic: Value(asrJuristic),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
    );
  }

  factory UserLocationData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserLocationData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      altitude: serializer.fromJson<double>(json['altitude']),
      timezone: serializer.fromJson<String>(json['timezone']),
      calculationMethod: serializer.fromJson<String>(json['calculationMethod']),
      asrJuristic: serializer.fromJson<String>(json['asrJuristic']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'altitude': serializer.toJson<double>(altitude),
      'timezone': serializer.toJson<String>(timezone),
      'calculationMethod': serializer.toJson<String>(calculationMethod),
      'asrJuristic': serializer.toJson<String>(asrJuristic),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  UserLocationData copyWith(
          {int? id,
          String? name,
          double? latitude,
          double? longitude,
          double? altitude,
          String? timezone,
          String? calculationMethod,
          String? asrJuristic,
          bool? isActive,
          DateTime? createdAt}) =>
      UserLocationData(
        id: id ?? this.id,
        name: name ?? this.name,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        altitude: altitude ?? this.altitude,
        timezone: timezone ?? this.timezone,
        calculationMethod: calculationMethod ?? this.calculationMethod,
        asrJuristic: asrJuristic ?? this.asrJuristic,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt ?? this.createdAt,
      );
  UserLocationData copyWithCompanion(UserLocationsCompanion data) {
    return UserLocationData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      altitude: data.altitude.present ? data.altitude.value : this.altitude,
      timezone: data.timezone.present ? data.timezone.value : this.timezone,
      calculationMethod: data.calculationMethod.present
          ? data.calculationMethod.value
          : this.calculationMethod,
      asrJuristic:
          data.asrJuristic.present ? data.asrJuristic.value : this.asrJuristic,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserLocationData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('altitude: $altitude, ')
          ..write('timezone: $timezone, ')
          ..write('calculationMethod: $calculationMethod, ')
          ..write('asrJuristic: $asrJuristic, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, latitude, longitude, altitude,
      timezone, calculationMethod, asrJuristic, isActive, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserLocationData &&
          other.id == this.id &&
          other.name == this.name &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.altitude == this.altitude &&
          other.timezone == this.timezone &&
          other.calculationMethod == this.calculationMethod &&
          other.asrJuristic == this.asrJuristic &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt);
}

class UserLocationsCompanion extends UpdateCompanion<UserLocationData> {
  final Value<int> id;
  final Value<String> name;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<double> altitude;
  final Value<String> timezone;
  final Value<String> calculationMethod;
  final Value<String> asrJuristic;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  const UserLocationsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.altitude = const Value.absent(),
    this.timezone = const Value.absent(),
    this.calculationMethod = const Value.absent(),
    this.asrJuristic = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  UserLocationsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required double latitude,
    required double longitude,
    this.altitude = const Value.absent(),
    this.timezone = const Value.absent(),
    this.calculationMethod = const Value.absent(),
    this.asrJuristic = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : name = Value(name),
        latitude = Value(latitude),
        longitude = Value(longitude);
  static Insertable<UserLocationData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<double>? altitude,
    Expression<String>? timezone,
    Expression<String>? calculationMethod,
    Expression<String>? asrJuristic,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (altitude != null) 'altitude': altitude,
      if (timezone != null) 'timezone': timezone,
      if (calculationMethod != null) 'calculation_method': calculationMethod,
      if (asrJuristic != null) 'asr_juristic': asrJuristic,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  UserLocationsCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<double>? latitude,
      Value<double>? longitude,
      Value<double>? altitude,
      Value<String>? timezone,
      Value<String>? calculationMethod,
      Value<String>? asrJuristic,
      Value<bool>? isActive,
      Value<DateTime>? createdAt}) {
    return UserLocationsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      altitude: altitude ?? this.altitude,
      timezone: timezone ?? this.timezone,
      calculationMethod: calculationMethod ?? this.calculationMethod,
      asrJuristic: asrJuristic ?? this.asrJuristic,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (altitude.present) {
      map['altitude'] = Variable<double>(altitude.value);
    }
    if (timezone.present) {
      map['timezone'] = Variable<String>(timezone.value);
    }
    if (calculationMethod.present) {
      map['calculation_method'] = Variable<String>(calculationMethod.value);
    }
    if (asrJuristic.present) {
      map['asr_juristic'] = Variable<String>(asrJuristic.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserLocationsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('altitude: $altitude, ')
          ..write('timezone: $timezone, ')
          ..write('calculationMethod: $calculationMethod, ')
          ..write('asrJuristic: $asrJuristic, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $PrayerTimesCacheTable extends PrayerTimesCache
    with TableInfo<$PrayerTimesCacheTable, PrayerTimesCacheData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrayerTimesCacheTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _locationIdMeta =
      const VerificationMeta('locationId');
  @override
  late final GeneratedColumn<int> locationId = GeneratedColumn<int>(
      'location_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES user_locations (id) ON DELETE CASCADE'));
  static const VerificationMeta _dateGregorianMeta =
      const VerificationMeta('dateGregorian');
  @override
  late final GeneratedColumn<DateTime> dateGregorian =
      GeneratedColumn<DateTime>('date_gregorian', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _fajrTimeMeta =
      const VerificationMeta('fajrTime');
  @override
  late final GeneratedColumn<DateTime> fajrTime = GeneratedColumn<DateTime>(
      'fajr_time', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _shurooqTimeMeta =
      const VerificationMeta('shurooqTime');
  @override
  late final GeneratedColumn<DateTime> shurooqTime = GeneratedColumn<DateTime>(
      'shurooq_time', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _dhuhrTimeMeta =
      const VerificationMeta('dhuhrTime');
  @override
  late final GeneratedColumn<DateTime> dhuhrTime = GeneratedColumn<DateTime>(
      'dhuhr_time', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _asrTimeMeta =
      const VerificationMeta('asrTime');
  @override
  late final GeneratedColumn<DateTime> asrTime = GeneratedColumn<DateTime>(
      'asr_time', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _maghribTimeMeta =
      const VerificationMeta('maghribTime');
  @override
  late final GeneratedColumn<DateTime> maghribTime = GeneratedColumn<DateTime>(
      'maghrib_time', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _ishaTimeMeta =
      const VerificationMeta('ishaTime');
  @override
  late final GeneratedColumn<DateTime> ishaTime = GeneratedColumn<DateTime>(
      'isha_time', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _qiyamLastThirdMeta =
      const VerificationMeta('qiyamLastThird');
  @override
  late final GeneratedColumn<DateTime> qiyamLastThird =
      GeneratedColumn<DateTime>('qiyam_last_third', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _solarNoonMeta =
      const VerificationMeta('solarNoon');
  @override
  late final GeneratedColumn<DateTime> solarNoon = GeneratedColumn<DateTime>(
      'solar_noon', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _qiblaAngleMeta =
      const VerificationMeta('qiblaAngle');
  @override
  late final GeneratedColumn<double> qiblaAngle = GeneratedColumn<double>(
      'qibla_angle', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        locationId,
        dateGregorian,
        fajrTime,
        shurooqTime,
        dhuhrTime,
        asrTime,
        maghribTime,
        ishaTime,
        qiyamLastThird,
        solarNoon,
        qiblaAngle,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prayer_times_cache';
  @override
  VerificationContext validateIntegrity(
      Insertable<PrayerTimesCacheData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('location_id')) {
      context.handle(
          _locationIdMeta,
          locationId.isAcceptableOrUnknown(
              data['location_id']!, _locationIdMeta));
    } else if (isInserting) {
      context.missing(_locationIdMeta);
    }
    if (data.containsKey('date_gregorian')) {
      context.handle(
          _dateGregorianMeta,
          dateGregorian.isAcceptableOrUnknown(
              data['date_gregorian']!, _dateGregorianMeta));
    } else if (isInserting) {
      context.missing(_dateGregorianMeta);
    }
    if (data.containsKey('fajr_time')) {
      context.handle(_fajrTimeMeta,
          fajrTime.isAcceptableOrUnknown(data['fajr_time']!, _fajrTimeMeta));
    } else if (isInserting) {
      context.missing(_fajrTimeMeta);
    }
    if (data.containsKey('shurooq_time')) {
      context.handle(
          _shurooqTimeMeta,
          shurooqTime.isAcceptableOrUnknown(
              data['shurooq_time']!, _shurooqTimeMeta));
    } else if (isInserting) {
      context.missing(_shurooqTimeMeta);
    }
    if (data.containsKey('dhuhr_time')) {
      context.handle(_dhuhrTimeMeta,
          dhuhrTime.isAcceptableOrUnknown(data['dhuhr_time']!, _dhuhrTimeMeta));
    } else if (isInserting) {
      context.missing(_dhuhrTimeMeta);
    }
    if (data.containsKey('asr_time')) {
      context.handle(_asrTimeMeta,
          asrTime.isAcceptableOrUnknown(data['asr_time']!, _asrTimeMeta));
    } else if (isInserting) {
      context.missing(_asrTimeMeta);
    }
    if (data.containsKey('maghrib_time')) {
      context.handle(
          _maghribTimeMeta,
          maghribTime.isAcceptableOrUnknown(
              data['maghrib_time']!, _maghribTimeMeta));
    } else if (isInserting) {
      context.missing(_maghribTimeMeta);
    }
    if (data.containsKey('isha_time')) {
      context.handle(_ishaTimeMeta,
          ishaTime.isAcceptableOrUnknown(data['isha_time']!, _ishaTimeMeta));
    } else if (isInserting) {
      context.missing(_ishaTimeMeta);
    }
    if (data.containsKey('qiyam_last_third')) {
      context.handle(
          _qiyamLastThirdMeta,
          qiyamLastThird.isAcceptableOrUnknown(
              data['qiyam_last_third']!, _qiyamLastThirdMeta));
    } else if (isInserting) {
      context.missing(_qiyamLastThirdMeta);
    }
    if (data.containsKey('solar_noon')) {
      context.handle(_solarNoonMeta,
          solarNoon.isAcceptableOrUnknown(data['solar_noon']!, _solarNoonMeta));
    } else if (isInserting) {
      context.missing(_solarNoonMeta);
    }
    if (data.containsKey('qibla_angle')) {
      context.handle(
          _qiblaAngleMeta,
          qiblaAngle.isAcceptableOrUnknown(
              data['qibla_angle']!, _qiblaAngleMeta));
    } else if (isInserting) {
      context.missing(_qiblaAngleMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PrayerTimesCacheData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PrayerTimesCacheData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      locationId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}location_id'])!,
      dateGregorian: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}date_gregorian'])!,
      fajrTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}fajr_time'])!,
      shurooqTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}shurooq_time'])!,
      dhuhrTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}dhuhr_time'])!,
      asrTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}asr_time'])!,
      maghribTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}maghrib_time'])!,
      ishaTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}isha_time'])!,
      qiyamLastThird: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}qiyam_last_third'])!,
      solarNoon: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}solar_noon'])!,
      qiblaAngle: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}qibla_angle'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $PrayerTimesCacheTable createAlias(String alias) {
    return $PrayerTimesCacheTable(attachedDatabase, alias);
  }
}

class PrayerTimesCacheData extends DataClass
    implements Insertable<PrayerTimesCacheData> {
  final int id;
  final int locationId;
  final DateTime dateGregorian;
  final DateTime fajrTime;
  final DateTime shurooqTime;
  final DateTime dhuhrTime;
  final DateTime asrTime;
  final DateTime maghribTime;
  final DateTime ishaTime;
  final DateTime qiyamLastThird;
  final DateTime solarNoon;
  final double qiblaAngle;
  final DateTime createdAt;
  const PrayerTimesCacheData(
      {required this.id,
      required this.locationId,
      required this.dateGregorian,
      required this.fajrTime,
      required this.shurooqTime,
      required this.dhuhrTime,
      required this.asrTime,
      required this.maghribTime,
      required this.ishaTime,
      required this.qiyamLastThird,
      required this.solarNoon,
      required this.qiblaAngle,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['location_id'] = Variable<int>(locationId);
    map['date_gregorian'] = Variable<DateTime>(dateGregorian);
    map['fajr_time'] = Variable<DateTime>(fajrTime);
    map['shurooq_time'] = Variable<DateTime>(shurooqTime);
    map['dhuhr_time'] = Variable<DateTime>(dhuhrTime);
    map['asr_time'] = Variable<DateTime>(asrTime);
    map['maghrib_time'] = Variable<DateTime>(maghribTime);
    map['isha_time'] = Variable<DateTime>(ishaTime);
    map['qiyam_last_third'] = Variable<DateTime>(qiyamLastThird);
    map['solar_noon'] = Variable<DateTime>(solarNoon);
    map['qibla_angle'] = Variable<double>(qiblaAngle);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PrayerTimesCacheCompanion toCompanion(bool nullToAbsent) {
    return PrayerTimesCacheCompanion(
      id: Value(id),
      locationId: Value(locationId),
      dateGregorian: Value(dateGregorian),
      fajrTime: Value(fajrTime),
      shurooqTime: Value(shurooqTime),
      dhuhrTime: Value(dhuhrTime),
      asrTime: Value(asrTime),
      maghribTime: Value(maghribTime),
      ishaTime: Value(ishaTime),
      qiyamLastThird: Value(qiyamLastThird),
      solarNoon: Value(solarNoon),
      qiblaAngle: Value(qiblaAngle),
      createdAt: Value(createdAt),
    );
  }

  factory PrayerTimesCacheData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PrayerTimesCacheData(
      id: serializer.fromJson<int>(json['id']),
      locationId: serializer.fromJson<int>(json['locationId']),
      dateGregorian: serializer.fromJson<DateTime>(json['dateGregorian']),
      fajrTime: serializer.fromJson<DateTime>(json['fajrTime']),
      shurooqTime: serializer.fromJson<DateTime>(json['shurooqTime']),
      dhuhrTime: serializer.fromJson<DateTime>(json['dhuhrTime']),
      asrTime: serializer.fromJson<DateTime>(json['asrTime']),
      maghribTime: serializer.fromJson<DateTime>(json['maghribTime']),
      ishaTime: serializer.fromJson<DateTime>(json['ishaTime']),
      qiyamLastThird: serializer.fromJson<DateTime>(json['qiyamLastThird']),
      solarNoon: serializer.fromJson<DateTime>(json['solarNoon']),
      qiblaAngle: serializer.fromJson<double>(json['qiblaAngle']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'locationId': serializer.toJson<int>(locationId),
      'dateGregorian': serializer.toJson<DateTime>(dateGregorian),
      'fajrTime': serializer.toJson<DateTime>(fajrTime),
      'shurooqTime': serializer.toJson<DateTime>(shurooqTime),
      'dhuhrTime': serializer.toJson<DateTime>(dhuhrTime),
      'asrTime': serializer.toJson<DateTime>(asrTime),
      'maghribTime': serializer.toJson<DateTime>(maghribTime),
      'ishaTime': serializer.toJson<DateTime>(ishaTime),
      'qiyamLastThird': serializer.toJson<DateTime>(qiyamLastThird),
      'solarNoon': serializer.toJson<DateTime>(solarNoon),
      'qiblaAngle': serializer.toJson<double>(qiblaAngle),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PrayerTimesCacheData copyWith(
          {int? id,
          int? locationId,
          DateTime? dateGregorian,
          DateTime? fajrTime,
          DateTime? shurooqTime,
          DateTime? dhuhrTime,
          DateTime? asrTime,
          DateTime? maghribTime,
          DateTime? ishaTime,
          DateTime? qiyamLastThird,
          DateTime? solarNoon,
          double? qiblaAngle,
          DateTime? createdAt}) =>
      PrayerTimesCacheData(
        id: id ?? this.id,
        locationId: locationId ?? this.locationId,
        dateGregorian: dateGregorian ?? this.dateGregorian,
        fajrTime: fajrTime ?? this.fajrTime,
        shurooqTime: shurooqTime ?? this.shurooqTime,
        dhuhrTime: dhuhrTime ?? this.dhuhrTime,
        asrTime: asrTime ?? this.asrTime,
        maghribTime: maghribTime ?? this.maghribTime,
        ishaTime: ishaTime ?? this.ishaTime,
        qiyamLastThird: qiyamLastThird ?? this.qiyamLastThird,
        solarNoon: solarNoon ?? this.solarNoon,
        qiblaAngle: qiblaAngle ?? this.qiblaAngle,
        createdAt: createdAt ?? this.createdAt,
      );
  PrayerTimesCacheData copyWithCompanion(PrayerTimesCacheCompanion data) {
    return PrayerTimesCacheData(
      id: data.id.present ? data.id.value : this.id,
      locationId:
          data.locationId.present ? data.locationId.value : this.locationId,
      dateGregorian: data.dateGregorian.present
          ? data.dateGregorian.value
          : this.dateGregorian,
      fajrTime: data.fajrTime.present ? data.fajrTime.value : this.fajrTime,
      shurooqTime:
          data.shurooqTime.present ? data.shurooqTime.value : this.shurooqTime,
      dhuhrTime: data.dhuhrTime.present ? data.dhuhrTime.value : this.dhuhrTime,
      asrTime: data.asrTime.present ? data.asrTime.value : this.asrTime,
      maghribTime:
          data.maghribTime.present ? data.maghribTime.value : this.maghribTime,
      ishaTime: data.ishaTime.present ? data.ishaTime.value : this.ishaTime,
      qiyamLastThird: data.qiyamLastThird.present
          ? data.qiyamLastThird.value
          : this.qiyamLastThird,
      solarNoon: data.solarNoon.present ? data.solarNoon.value : this.solarNoon,
      qiblaAngle:
          data.qiblaAngle.present ? data.qiblaAngle.value : this.qiblaAngle,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PrayerTimesCacheData(')
          ..write('id: $id, ')
          ..write('locationId: $locationId, ')
          ..write('dateGregorian: $dateGregorian, ')
          ..write('fajrTime: $fajrTime, ')
          ..write('shurooqTime: $shurooqTime, ')
          ..write('dhuhrTime: $dhuhrTime, ')
          ..write('asrTime: $asrTime, ')
          ..write('maghribTime: $maghribTime, ')
          ..write('ishaTime: $ishaTime, ')
          ..write('qiyamLastThird: $qiyamLastThird, ')
          ..write('solarNoon: $solarNoon, ')
          ..write('qiblaAngle: $qiblaAngle, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      locationId,
      dateGregorian,
      fajrTime,
      shurooqTime,
      dhuhrTime,
      asrTime,
      maghribTime,
      ishaTime,
      qiyamLastThird,
      solarNoon,
      qiblaAngle,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PrayerTimesCacheData &&
          other.id == this.id &&
          other.locationId == this.locationId &&
          other.dateGregorian == this.dateGregorian &&
          other.fajrTime == this.fajrTime &&
          other.shurooqTime == this.shurooqTime &&
          other.dhuhrTime == this.dhuhrTime &&
          other.asrTime == this.asrTime &&
          other.maghribTime == this.maghribTime &&
          other.ishaTime == this.ishaTime &&
          other.qiyamLastThird == this.qiyamLastThird &&
          other.solarNoon == this.solarNoon &&
          other.qiblaAngle == this.qiblaAngle &&
          other.createdAt == this.createdAt);
}

class PrayerTimesCacheCompanion extends UpdateCompanion<PrayerTimesCacheData> {
  final Value<int> id;
  final Value<int> locationId;
  final Value<DateTime> dateGregorian;
  final Value<DateTime> fajrTime;
  final Value<DateTime> shurooqTime;
  final Value<DateTime> dhuhrTime;
  final Value<DateTime> asrTime;
  final Value<DateTime> maghribTime;
  final Value<DateTime> ishaTime;
  final Value<DateTime> qiyamLastThird;
  final Value<DateTime> solarNoon;
  final Value<double> qiblaAngle;
  final Value<DateTime> createdAt;
  const PrayerTimesCacheCompanion({
    this.id = const Value.absent(),
    this.locationId = const Value.absent(),
    this.dateGregorian = const Value.absent(),
    this.fajrTime = const Value.absent(),
    this.shurooqTime = const Value.absent(),
    this.dhuhrTime = const Value.absent(),
    this.asrTime = const Value.absent(),
    this.maghribTime = const Value.absent(),
    this.ishaTime = const Value.absent(),
    this.qiyamLastThird = const Value.absent(),
    this.solarNoon = const Value.absent(),
    this.qiblaAngle = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  PrayerTimesCacheCompanion.insert({
    this.id = const Value.absent(),
    required int locationId,
    required DateTime dateGregorian,
    required DateTime fajrTime,
    required DateTime shurooqTime,
    required DateTime dhuhrTime,
    required DateTime asrTime,
    required DateTime maghribTime,
    required DateTime ishaTime,
    required DateTime qiyamLastThird,
    required DateTime solarNoon,
    required double qiblaAngle,
    this.createdAt = const Value.absent(),
  })  : locationId = Value(locationId),
        dateGregorian = Value(dateGregorian),
        fajrTime = Value(fajrTime),
        shurooqTime = Value(shurooqTime),
        dhuhrTime = Value(dhuhrTime),
        asrTime = Value(asrTime),
        maghribTime = Value(maghribTime),
        ishaTime = Value(ishaTime),
        qiyamLastThird = Value(qiyamLastThird),
        solarNoon = Value(solarNoon),
        qiblaAngle = Value(qiblaAngle);
  static Insertable<PrayerTimesCacheData> custom({
    Expression<int>? id,
    Expression<int>? locationId,
    Expression<DateTime>? dateGregorian,
    Expression<DateTime>? fajrTime,
    Expression<DateTime>? shurooqTime,
    Expression<DateTime>? dhuhrTime,
    Expression<DateTime>? asrTime,
    Expression<DateTime>? maghribTime,
    Expression<DateTime>? ishaTime,
    Expression<DateTime>? qiyamLastThird,
    Expression<DateTime>? solarNoon,
    Expression<double>? qiblaAngle,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (locationId != null) 'location_id': locationId,
      if (dateGregorian != null) 'date_gregorian': dateGregorian,
      if (fajrTime != null) 'fajr_time': fajrTime,
      if (shurooqTime != null) 'shurooq_time': shurooqTime,
      if (dhuhrTime != null) 'dhuhr_time': dhuhrTime,
      if (asrTime != null) 'asr_time': asrTime,
      if (maghribTime != null) 'maghrib_time': maghribTime,
      if (ishaTime != null) 'isha_time': ishaTime,
      if (qiyamLastThird != null) 'qiyam_last_third': qiyamLastThird,
      if (solarNoon != null) 'solar_noon': solarNoon,
      if (qiblaAngle != null) 'qibla_angle': qiblaAngle,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  PrayerTimesCacheCompanion copyWith(
      {Value<int>? id,
      Value<int>? locationId,
      Value<DateTime>? dateGregorian,
      Value<DateTime>? fajrTime,
      Value<DateTime>? shurooqTime,
      Value<DateTime>? dhuhrTime,
      Value<DateTime>? asrTime,
      Value<DateTime>? maghribTime,
      Value<DateTime>? ishaTime,
      Value<DateTime>? qiyamLastThird,
      Value<DateTime>? solarNoon,
      Value<double>? qiblaAngle,
      Value<DateTime>? createdAt}) {
    return PrayerTimesCacheCompanion(
      id: id ?? this.id,
      locationId: locationId ?? this.locationId,
      dateGregorian: dateGregorian ?? this.dateGregorian,
      fajrTime: fajrTime ?? this.fajrTime,
      shurooqTime: shurooqTime ?? this.shurooqTime,
      dhuhrTime: dhuhrTime ?? this.dhuhrTime,
      asrTime: asrTime ?? this.asrTime,
      maghribTime: maghribTime ?? this.maghribTime,
      ishaTime: ishaTime ?? this.ishaTime,
      qiyamLastThird: qiyamLastThird ?? this.qiyamLastThird,
      solarNoon: solarNoon ?? this.solarNoon,
      qiblaAngle: qiblaAngle ?? this.qiblaAngle,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (locationId.present) {
      map['location_id'] = Variable<int>(locationId.value);
    }
    if (dateGregorian.present) {
      map['date_gregorian'] = Variable<DateTime>(dateGregorian.value);
    }
    if (fajrTime.present) {
      map['fajr_time'] = Variable<DateTime>(fajrTime.value);
    }
    if (shurooqTime.present) {
      map['shurooq_time'] = Variable<DateTime>(shurooqTime.value);
    }
    if (dhuhrTime.present) {
      map['dhuhr_time'] = Variable<DateTime>(dhuhrTime.value);
    }
    if (asrTime.present) {
      map['asr_time'] = Variable<DateTime>(asrTime.value);
    }
    if (maghribTime.present) {
      map['maghrib_time'] = Variable<DateTime>(maghribTime.value);
    }
    if (ishaTime.present) {
      map['isha_time'] = Variable<DateTime>(ishaTime.value);
    }
    if (qiyamLastThird.present) {
      map['qiyam_last_third'] = Variable<DateTime>(qiyamLastThird.value);
    }
    if (solarNoon.present) {
      map['solar_noon'] = Variable<DateTime>(solarNoon.value);
    }
    if (qiblaAngle.present) {
      map['qibla_angle'] = Variable<double>(qiblaAngle.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrayerTimesCacheCompanion(')
          ..write('id: $id, ')
          ..write('locationId: $locationId, ')
          ..write('dateGregorian: $dateGregorian, ')
          ..write('fajrTime: $fajrTime, ')
          ..write('shurooqTime: $shurooqTime, ')
          ..write('dhuhrTime: $dhuhrTime, ')
          ..write('asrTime: $asrTime, ')
          ..write('maghribTime: $maghribTime, ')
          ..write('ishaTime: $ishaTime, ')
          ..write('qiyamLastThird: $qiyamLastThird, ')
          ..write('solarNoon: $solarNoon, ')
          ..write('qiblaAngle: $qiblaAngle, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $HijriCalendarDaysTable extends HijriCalendarDays
    with TableInfo<$HijriCalendarDaysTable, HijriCalendarDayData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HijriCalendarDaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _gregorianDateMeta =
      const VerificationMeta('gregorianDate');
  @override
  late final GeneratedColumn<DateTime> gregorianDate =
      GeneratedColumn<DateTime>('gregorian_date', aliasedName, false,
          type: DriftSqlType.dateTime,
          requiredDuringInsert: true,
          defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _hijriYearMeta =
      const VerificationMeta('hijriYear');
  @override
  late final GeneratedColumn<int> hijriYear = GeneratedColumn<int>(
      'hijri_year', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _hijriMonthMeta =
      const VerificationMeta('hijriMonth');
  @override
  late final GeneratedColumn<int> hijriMonth = GeneratedColumn<int>(
      'hijri_month', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _hijriDayMeta =
      const VerificationMeta('hijriDay');
  @override
  late final GeneratedColumn<int> hijriDay = GeneratedColumn<int>(
      'hijri_day', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _moonPhaseCodeMeta =
      const VerificationMeta('moonPhaseCode');
  @override
  late final GeneratedColumn<String> moonPhaseCode = GeneratedColumn<String>(
      'moon_phase_code', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _moonIlluminationPercentMeta =
      const VerificationMeta('moonIlluminationPercent');
  @override
  late final GeneratedColumn<double> moonIlluminationPercent =
      GeneratedColumn<double>('moon_illumination_percent', aliasedName, true,
          type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _isSightVerifiedMeta =
      const VerificationMeta('isSightVerified');
  @override
  late final GeneratedColumn<bool> isSightVerified = GeneratedColumn<bool>(
      'is_sight_verified', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_sight_verified" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        gregorianDate,
        hijriYear,
        hijriMonth,
        hijriDay,
        moonPhaseCode,
        moonIlluminationPercent,
        isSightVerified
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hijri_calendar_days';
  @override
  VerificationContext validateIntegrity(
      Insertable<HijriCalendarDayData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('gregorian_date')) {
      context.handle(
          _gregorianDateMeta,
          gregorianDate.isAcceptableOrUnknown(
              data['gregorian_date']!, _gregorianDateMeta));
    } else if (isInserting) {
      context.missing(_gregorianDateMeta);
    }
    if (data.containsKey('hijri_year')) {
      context.handle(_hijriYearMeta,
          hijriYear.isAcceptableOrUnknown(data['hijri_year']!, _hijriYearMeta));
    } else if (isInserting) {
      context.missing(_hijriYearMeta);
    }
    if (data.containsKey('hijri_month')) {
      context.handle(
          _hijriMonthMeta,
          hijriMonth.isAcceptableOrUnknown(
              data['hijri_month']!, _hijriMonthMeta));
    } else if (isInserting) {
      context.missing(_hijriMonthMeta);
    }
    if (data.containsKey('hijri_day')) {
      context.handle(_hijriDayMeta,
          hijriDay.isAcceptableOrUnknown(data['hijri_day']!, _hijriDayMeta));
    } else if (isInserting) {
      context.missing(_hijriDayMeta);
    }
    if (data.containsKey('moon_phase_code')) {
      context.handle(
          _moonPhaseCodeMeta,
          moonPhaseCode.isAcceptableOrUnknown(
              data['moon_phase_code']!, _moonPhaseCodeMeta));
    } else if (isInserting) {
      context.missing(_moonPhaseCodeMeta);
    }
    if (data.containsKey('moon_illumination_percent')) {
      context.handle(
          _moonIlluminationPercentMeta,
          moonIlluminationPercent.isAcceptableOrUnknown(
              data['moon_illumination_percent']!,
              _moonIlluminationPercentMeta));
    }
    if (data.containsKey('is_sight_verified')) {
      context.handle(
          _isSightVerifiedMeta,
          isSightVerified.isAcceptableOrUnknown(
              data['is_sight_verified']!, _isSightVerifiedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HijriCalendarDayData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HijriCalendarDayData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      gregorianDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}gregorian_date'])!,
      hijriYear: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}hijri_year'])!,
      hijriMonth: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}hijri_month'])!,
      hijriDay: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}hijri_day'])!,
      moonPhaseCode: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}moon_phase_code'])!,
      moonIlluminationPercent: attachedDatabase.typeMapping.read(
          DriftSqlType.double,
          data['${effectivePrefix}moon_illumination_percent']),
      isSightVerified: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}is_sight_verified'])!,
    );
  }

  @override
  $HijriCalendarDaysTable createAlias(String alias) {
    return $HijriCalendarDaysTable(attachedDatabase, alias);
  }
}

class HijriCalendarDayData extends DataClass
    implements Insertable<HijriCalendarDayData> {
  final int id;
  final DateTime gregorianDate;
  final int hijriYear;
  final int hijriMonth;
  final int hijriDay;
  final String moonPhaseCode;
  final double? moonIlluminationPercent;
  final bool isSightVerified;
  const HijriCalendarDayData(
      {required this.id,
      required this.gregorianDate,
      required this.hijriYear,
      required this.hijriMonth,
      required this.hijriDay,
      required this.moonPhaseCode,
      this.moonIlluminationPercent,
      required this.isSightVerified});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['gregorian_date'] = Variable<DateTime>(gregorianDate);
    map['hijri_year'] = Variable<int>(hijriYear);
    map['hijri_month'] = Variable<int>(hijriMonth);
    map['hijri_day'] = Variable<int>(hijriDay);
    map['moon_phase_code'] = Variable<String>(moonPhaseCode);
    if (!nullToAbsent || moonIlluminationPercent != null) {
      map['moon_illumination_percent'] =
          Variable<double>(moonIlluminationPercent);
    }
    map['is_sight_verified'] = Variable<bool>(isSightVerified);
    return map;
  }

  HijriCalendarDaysCompanion toCompanion(bool nullToAbsent) {
    return HijriCalendarDaysCompanion(
      id: Value(id),
      gregorianDate: Value(gregorianDate),
      hijriYear: Value(hijriYear),
      hijriMonth: Value(hijriMonth),
      hijriDay: Value(hijriDay),
      moonPhaseCode: Value(moonPhaseCode),
      moonIlluminationPercent: moonIlluminationPercent == null && nullToAbsent
          ? const Value.absent()
          : Value(moonIlluminationPercent),
      isSightVerified: Value(isSightVerified),
    );
  }

  factory HijriCalendarDayData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HijriCalendarDayData(
      id: serializer.fromJson<int>(json['id']),
      gregorianDate: serializer.fromJson<DateTime>(json['gregorianDate']),
      hijriYear: serializer.fromJson<int>(json['hijriYear']),
      hijriMonth: serializer.fromJson<int>(json['hijriMonth']),
      hijriDay: serializer.fromJson<int>(json['hijriDay']),
      moonPhaseCode: serializer.fromJson<String>(json['moonPhaseCode']),
      moonIlluminationPercent:
          serializer.fromJson<double?>(json['moonIlluminationPercent']),
      isSightVerified: serializer.fromJson<bool>(json['isSightVerified']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gregorianDate': serializer.toJson<DateTime>(gregorianDate),
      'hijriYear': serializer.toJson<int>(hijriYear),
      'hijriMonth': serializer.toJson<int>(hijriMonth),
      'hijriDay': serializer.toJson<int>(hijriDay),
      'moonPhaseCode': serializer.toJson<String>(moonPhaseCode),
      'moonIlluminationPercent':
          serializer.toJson<double?>(moonIlluminationPercent),
      'isSightVerified': serializer.toJson<bool>(isSightVerified),
    };
  }

  HijriCalendarDayData copyWith(
          {int? id,
          DateTime? gregorianDate,
          int? hijriYear,
          int? hijriMonth,
          int? hijriDay,
          String? moonPhaseCode,
          Value<double?> moonIlluminationPercent = const Value.absent(),
          bool? isSightVerified}) =>
      HijriCalendarDayData(
        id: id ?? this.id,
        gregorianDate: gregorianDate ?? this.gregorianDate,
        hijriYear: hijriYear ?? this.hijriYear,
        hijriMonth: hijriMonth ?? this.hijriMonth,
        hijriDay: hijriDay ?? this.hijriDay,
        moonPhaseCode: moonPhaseCode ?? this.moonPhaseCode,
        moonIlluminationPercent: moonIlluminationPercent.present
            ? moonIlluminationPercent.value
            : this.moonIlluminationPercent,
        isSightVerified: isSightVerified ?? this.isSightVerified,
      );
  HijriCalendarDayData copyWithCompanion(HijriCalendarDaysCompanion data) {
    return HijriCalendarDayData(
      id: data.id.present ? data.id.value : this.id,
      gregorianDate: data.gregorianDate.present
          ? data.gregorianDate.value
          : this.gregorianDate,
      hijriYear: data.hijriYear.present ? data.hijriYear.value : this.hijriYear,
      hijriMonth:
          data.hijriMonth.present ? data.hijriMonth.value : this.hijriMonth,
      hijriDay: data.hijriDay.present ? data.hijriDay.value : this.hijriDay,
      moonPhaseCode: data.moonPhaseCode.present
          ? data.moonPhaseCode.value
          : this.moonPhaseCode,
      moonIlluminationPercent: data.moonIlluminationPercent.present
          ? data.moonIlluminationPercent.value
          : this.moonIlluminationPercent,
      isSightVerified: data.isSightVerified.present
          ? data.isSightVerified.value
          : this.isSightVerified,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HijriCalendarDayData(')
          ..write('id: $id, ')
          ..write('gregorianDate: $gregorianDate, ')
          ..write('hijriYear: $hijriYear, ')
          ..write('hijriMonth: $hijriMonth, ')
          ..write('hijriDay: $hijriDay, ')
          ..write('moonPhaseCode: $moonPhaseCode, ')
          ..write('moonIlluminationPercent: $moonIlluminationPercent, ')
          ..write('isSightVerified: $isSightVerified')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, gregorianDate, hijriYear, hijriMonth,
      hijriDay, moonPhaseCode, moonIlluminationPercent, isSightVerified);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HijriCalendarDayData &&
          other.id == this.id &&
          other.gregorianDate == this.gregorianDate &&
          other.hijriYear == this.hijriYear &&
          other.hijriMonth == this.hijriMonth &&
          other.hijriDay == this.hijriDay &&
          other.moonPhaseCode == this.moonPhaseCode &&
          other.moonIlluminationPercent == this.moonIlluminationPercent &&
          other.isSightVerified == this.isSightVerified);
}

class HijriCalendarDaysCompanion extends UpdateCompanion<HijriCalendarDayData> {
  final Value<int> id;
  final Value<DateTime> gregorianDate;
  final Value<int> hijriYear;
  final Value<int> hijriMonth;
  final Value<int> hijriDay;
  final Value<String> moonPhaseCode;
  final Value<double?> moonIlluminationPercent;
  final Value<bool> isSightVerified;
  const HijriCalendarDaysCompanion({
    this.id = const Value.absent(),
    this.gregorianDate = const Value.absent(),
    this.hijriYear = const Value.absent(),
    this.hijriMonth = const Value.absent(),
    this.hijriDay = const Value.absent(),
    this.moonPhaseCode = const Value.absent(),
    this.moonIlluminationPercent = const Value.absent(),
    this.isSightVerified = const Value.absent(),
  });
  HijriCalendarDaysCompanion.insert({
    this.id = const Value.absent(),
    required DateTime gregorianDate,
    required int hijriYear,
    required int hijriMonth,
    required int hijriDay,
    required String moonPhaseCode,
    this.moonIlluminationPercent = const Value.absent(),
    this.isSightVerified = const Value.absent(),
  })  : gregorianDate = Value(gregorianDate),
        hijriYear = Value(hijriYear),
        hijriMonth = Value(hijriMonth),
        hijriDay = Value(hijriDay),
        moonPhaseCode = Value(moonPhaseCode);
  static Insertable<HijriCalendarDayData> custom({
    Expression<int>? id,
    Expression<DateTime>? gregorianDate,
    Expression<int>? hijriYear,
    Expression<int>? hijriMonth,
    Expression<int>? hijriDay,
    Expression<String>? moonPhaseCode,
    Expression<double>? moonIlluminationPercent,
    Expression<bool>? isSightVerified,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gregorianDate != null) 'gregorian_date': gregorianDate,
      if (hijriYear != null) 'hijri_year': hijriYear,
      if (hijriMonth != null) 'hijri_month': hijriMonth,
      if (hijriDay != null) 'hijri_day': hijriDay,
      if (moonPhaseCode != null) 'moon_phase_code': moonPhaseCode,
      if (moonIlluminationPercent != null)
        'moon_illumination_percent': moonIlluminationPercent,
      if (isSightVerified != null) 'is_sight_verified': isSightVerified,
    });
  }

  HijriCalendarDaysCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? gregorianDate,
      Value<int>? hijriYear,
      Value<int>? hijriMonth,
      Value<int>? hijriDay,
      Value<String>? moonPhaseCode,
      Value<double?>? moonIlluminationPercent,
      Value<bool>? isSightVerified}) {
    return HijriCalendarDaysCompanion(
      id: id ?? this.id,
      gregorianDate: gregorianDate ?? this.gregorianDate,
      hijriYear: hijriYear ?? this.hijriYear,
      hijriMonth: hijriMonth ?? this.hijriMonth,
      hijriDay: hijriDay ?? this.hijriDay,
      moonPhaseCode: moonPhaseCode ?? this.moonPhaseCode,
      moonIlluminationPercent:
          moonIlluminationPercent ?? this.moonIlluminationPercent,
      isSightVerified: isSightVerified ?? this.isSightVerified,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gregorianDate.present) {
      map['gregorian_date'] = Variable<DateTime>(gregorianDate.value);
    }
    if (hijriYear.present) {
      map['hijri_year'] = Variable<int>(hijriYear.value);
    }
    if (hijriMonth.present) {
      map['hijri_month'] = Variable<int>(hijriMonth.value);
    }
    if (hijriDay.present) {
      map['hijri_day'] = Variable<int>(hijriDay.value);
    }
    if (moonPhaseCode.present) {
      map['moon_phase_code'] = Variable<String>(moonPhaseCode.value);
    }
    if (moonIlluminationPercent.present) {
      map['moon_illumination_percent'] =
          Variable<double>(moonIlluminationPercent.value);
    }
    if (isSightVerified.present) {
      map['is_sight_verified'] = Variable<bool>(isSightVerified.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HijriCalendarDaysCompanion(')
          ..write('id: $id, ')
          ..write('gregorianDate: $gregorianDate, ')
          ..write('hijriYear: $hijriYear, ')
          ..write('hijriMonth: $hijriMonth, ')
          ..write('hijriDay: $hijriDay, ')
          ..write('moonPhaseCode: $moonPhaseCode, ')
          ..write('moonIlluminationPercent: $moonIlluminationPercent, ')
          ..write('isSightVerified: $isSightVerified')
          ..write(')'))
        .toString();
  }
}

class $IslamicEventsTable extends IslamicEvents
    with TableInfo<$IslamicEventsTable, IslamicEventData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IslamicEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _titleArMeta =
      const VerificationMeta('titleAr');
  @override
  late final GeneratedColumn<String> titleAr = GeneratedColumn<String>(
      'title_ar', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleEnMeta =
      const VerificationMeta('titleEn');
  @override
  late final GeneratedColumn<String> titleEn = GeneratedColumn<String>(
      'title_en', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _eventTypeMeta =
      const VerificationMeta('eventType');
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
      'event_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _hijriMonthMeta =
      const VerificationMeta('hijriMonth');
  @override
  late final GeneratedColumn<int> hijriMonth = GeneratedColumn<int>(
      'hijri_month', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _hijriDayMeta =
      const VerificationMeta('hijriDay');
  @override
  late final GeneratedColumn<int> hijriDay = GeneratedColumn<int>(
      'hijri_day', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _durationDaysMeta =
      const VerificationMeta('durationDays');
  @override
  late final GeneratedColumn<int> durationDays = GeneratedColumn<int>(
      'duration_days', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _leadNotificationHoursMeta =
      const VerificationMeta('leadNotificationHours');
  @override
  late final GeneratedColumn<int> leadNotificationHours = GeneratedColumn<int>(
      'lead_notification_hours', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(24));
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isEnabledMeta =
      const VerificationMeta('isEnabled');
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
      'is_enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_enabled" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        titleAr,
        titleEn,
        eventType,
        hijriMonth,
        hijriDay,
        durationDays,
        leadNotificationHours,
        description,
        isEnabled
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'islamic_events';
  @override
  VerificationContext validateIntegrity(Insertable<IslamicEventData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title_ar')) {
      context.handle(_titleArMeta,
          titleAr.isAcceptableOrUnknown(data['title_ar']!, _titleArMeta));
    } else if (isInserting) {
      context.missing(_titleArMeta);
    }
    if (data.containsKey('title_en')) {
      context.handle(_titleEnMeta,
          titleEn.isAcceptableOrUnknown(data['title_en']!, _titleEnMeta));
    } else if (isInserting) {
      context.missing(_titleEnMeta);
    }
    if (data.containsKey('event_type')) {
      context.handle(_eventTypeMeta,
          eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta));
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('hijri_month')) {
      context.handle(
          _hijriMonthMeta,
          hijriMonth.isAcceptableOrUnknown(
              data['hijri_month']!, _hijriMonthMeta));
    } else if (isInserting) {
      context.missing(_hijriMonthMeta);
    }
    if (data.containsKey('hijri_day')) {
      context.handle(_hijriDayMeta,
          hijriDay.isAcceptableOrUnknown(data['hijri_day']!, _hijriDayMeta));
    } else if (isInserting) {
      context.missing(_hijriDayMeta);
    }
    if (data.containsKey('duration_days')) {
      context.handle(
          _durationDaysMeta,
          durationDays.isAcceptableOrUnknown(
              data['duration_days']!, _durationDaysMeta));
    }
    if (data.containsKey('lead_notification_hours')) {
      context.handle(
          _leadNotificationHoursMeta,
          leadNotificationHours.isAcceptableOrUnknown(
              data['lead_notification_hours']!, _leadNotificationHoursMeta));
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('is_enabled')) {
      context.handle(_isEnabledMeta,
          isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IslamicEventData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IslamicEventData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      titleAr: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title_ar'])!,
      titleEn: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title_en'])!,
      eventType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}event_type'])!,
      hijriMonth: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}hijri_month'])!,
      hijriDay: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}hijri_day'])!,
      durationDays: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_days'])!,
      leadNotificationHours: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}lead_notification_hours'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      isEnabled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_enabled'])!,
    );
  }

  @override
  $IslamicEventsTable createAlias(String alias) {
    return $IslamicEventsTable(attachedDatabase, alias);
  }
}

class IslamicEventData extends DataClass
    implements Insertable<IslamicEventData> {
  final int id;
  final String titleAr;
  final String titleEn;
  final String eventType;
  final int hijriMonth;
  final int hijriDay;
  final int durationDays;
  final int leadNotificationHours;
  final String? description;
  final bool isEnabled;
  const IslamicEventData(
      {required this.id,
      required this.titleAr,
      required this.titleEn,
      required this.eventType,
      required this.hijriMonth,
      required this.hijriDay,
      required this.durationDays,
      required this.leadNotificationHours,
      this.description,
      required this.isEnabled});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title_ar'] = Variable<String>(titleAr);
    map['title_en'] = Variable<String>(titleEn);
    map['event_type'] = Variable<String>(eventType);
    map['hijri_month'] = Variable<int>(hijriMonth);
    map['hijri_day'] = Variable<int>(hijriDay);
    map['duration_days'] = Variable<int>(durationDays);
    map['lead_notification_hours'] = Variable<int>(leadNotificationHours);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['is_enabled'] = Variable<bool>(isEnabled);
    return map;
  }

  IslamicEventsCompanion toCompanion(bool nullToAbsent) {
    return IslamicEventsCompanion(
      id: Value(id),
      titleAr: Value(titleAr),
      titleEn: Value(titleEn),
      eventType: Value(eventType),
      hijriMonth: Value(hijriMonth),
      hijriDay: Value(hijriDay),
      durationDays: Value(durationDays),
      leadNotificationHours: Value(leadNotificationHours),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      isEnabled: Value(isEnabled),
    );
  }

  factory IslamicEventData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IslamicEventData(
      id: serializer.fromJson<int>(json['id']),
      titleAr: serializer.fromJson<String>(json['titleAr']),
      titleEn: serializer.fromJson<String>(json['titleEn']),
      eventType: serializer.fromJson<String>(json['eventType']),
      hijriMonth: serializer.fromJson<int>(json['hijriMonth']),
      hijriDay: serializer.fromJson<int>(json['hijriDay']),
      durationDays: serializer.fromJson<int>(json['durationDays']),
      leadNotificationHours:
          serializer.fromJson<int>(json['leadNotificationHours']),
      description: serializer.fromJson<String?>(json['description']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'titleAr': serializer.toJson<String>(titleAr),
      'titleEn': serializer.toJson<String>(titleEn),
      'eventType': serializer.toJson<String>(eventType),
      'hijriMonth': serializer.toJson<int>(hijriMonth),
      'hijriDay': serializer.toJson<int>(hijriDay),
      'durationDays': serializer.toJson<int>(durationDays),
      'leadNotificationHours': serializer.toJson<int>(leadNotificationHours),
      'description': serializer.toJson<String?>(description),
      'isEnabled': serializer.toJson<bool>(isEnabled),
    };
  }

  IslamicEventData copyWith(
          {int? id,
          String? titleAr,
          String? titleEn,
          String? eventType,
          int? hijriMonth,
          int? hijriDay,
          int? durationDays,
          int? leadNotificationHours,
          Value<String?> description = const Value.absent(),
          bool? isEnabled}) =>
      IslamicEventData(
        id: id ?? this.id,
        titleAr: titleAr ?? this.titleAr,
        titleEn: titleEn ?? this.titleEn,
        eventType: eventType ?? this.eventType,
        hijriMonth: hijriMonth ?? this.hijriMonth,
        hijriDay: hijriDay ?? this.hijriDay,
        durationDays: durationDays ?? this.durationDays,
        leadNotificationHours:
            leadNotificationHours ?? this.leadNotificationHours,
        description: description.present ? description.value : this.description,
        isEnabled: isEnabled ?? this.isEnabled,
      );
  IslamicEventData copyWithCompanion(IslamicEventsCompanion data) {
    return IslamicEventData(
      id: data.id.present ? data.id.value : this.id,
      titleAr: data.titleAr.present ? data.titleAr.value : this.titleAr,
      titleEn: data.titleEn.present ? data.titleEn.value : this.titleEn,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      hijriMonth:
          data.hijriMonth.present ? data.hijriMonth.value : this.hijriMonth,
      hijriDay: data.hijriDay.present ? data.hijriDay.value : this.hijriDay,
      durationDays: data.durationDays.present
          ? data.durationDays.value
          : this.durationDays,
      leadNotificationHours: data.leadNotificationHours.present
          ? data.leadNotificationHours.value
          : this.leadNotificationHours,
      description:
          data.description.present ? data.description.value : this.description,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IslamicEventData(')
          ..write('id: $id, ')
          ..write('titleAr: $titleAr, ')
          ..write('titleEn: $titleEn, ')
          ..write('eventType: $eventType, ')
          ..write('hijriMonth: $hijriMonth, ')
          ..write('hijriDay: $hijriDay, ')
          ..write('durationDays: $durationDays, ')
          ..write('leadNotificationHours: $leadNotificationHours, ')
          ..write('description: $description, ')
          ..write('isEnabled: $isEnabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, titleAr, titleEn, eventType, hijriMonth,
      hijriDay, durationDays, leadNotificationHours, description, isEnabled);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IslamicEventData &&
          other.id == this.id &&
          other.titleAr == this.titleAr &&
          other.titleEn == this.titleEn &&
          other.eventType == this.eventType &&
          other.hijriMonth == this.hijriMonth &&
          other.hijriDay == this.hijriDay &&
          other.durationDays == this.durationDays &&
          other.leadNotificationHours == this.leadNotificationHours &&
          other.description == this.description &&
          other.isEnabled == this.isEnabled);
}

class IslamicEventsCompanion extends UpdateCompanion<IslamicEventData> {
  final Value<int> id;
  final Value<String> titleAr;
  final Value<String> titleEn;
  final Value<String> eventType;
  final Value<int> hijriMonth;
  final Value<int> hijriDay;
  final Value<int> durationDays;
  final Value<int> leadNotificationHours;
  final Value<String?> description;
  final Value<bool> isEnabled;
  const IslamicEventsCompanion({
    this.id = const Value.absent(),
    this.titleAr = const Value.absent(),
    this.titleEn = const Value.absent(),
    this.eventType = const Value.absent(),
    this.hijriMonth = const Value.absent(),
    this.hijriDay = const Value.absent(),
    this.durationDays = const Value.absent(),
    this.leadNotificationHours = const Value.absent(),
    this.description = const Value.absent(),
    this.isEnabled = const Value.absent(),
  });
  IslamicEventsCompanion.insert({
    this.id = const Value.absent(),
    required String titleAr,
    required String titleEn,
    required String eventType,
    required int hijriMonth,
    required int hijriDay,
    this.durationDays = const Value.absent(),
    this.leadNotificationHours = const Value.absent(),
    this.description = const Value.absent(),
    this.isEnabled = const Value.absent(),
  })  : titleAr = Value(titleAr),
        titleEn = Value(titleEn),
        eventType = Value(eventType),
        hijriMonth = Value(hijriMonth),
        hijriDay = Value(hijriDay);
  static Insertable<IslamicEventData> custom({
    Expression<int>? id,
    Expression<String>? titleAr,
    Expression<String>? titleEn,
    Expression<String>? eventType,
    Expression<int>? hijriMonth,
    Expression<int>? hijriDay,
    Expression<int>? durationDays,
    Expression<int>? leadNotificationHours,
    Expression<String>? description,
    Expression<bool>? isEnabled,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (titleAr != null) 'title_ar': titleAr,
      if (titleEn != null) 'title_en': titleEn,
      if (eventType != null) 'event_type': eventType,
      if (hijriMonth != null) 'hijri_month': hijriMonth,
      if (hijriDay != null) 'hijri_day': hijriDay,
      if (durationDays != null) 'duration_days': durationDays,
      if (leadNotificationHours != null)
        'lead_notification_hours': leadNotificationHours,
      if (description != null) 'description': description,
      if (isEnabled != null) 'is_enabled': isEnabled,
    });
  }

  IslamicEventsCompanion copyWith(
      {Value<int>? id,
      Value<String>? titleAr,
      Value<String>? titleEn,
      Value<String>? eventType,
      Value<int>? hijriMonth,
      Value<int>? hijriDay,
      Value<int>? durationDays,
      Value<int>? leadNotificationHours,
      Value<String?>? description,
      Value<bool>? isEnabled}) {
    return IslamicEventsCompanion(
      id: id ?? this.id,
      titleAr: titleAr ?? this.titleAr,
      titleEn: titleEn ?? this.titleEn,
      eventType: eventType ?? this.eventType,
      hijriMonth: hijriMonth ?? this.hijriMonth,
      hijriDay: hijriDay ?? this.hijriDay,
      durationDays: durationDays ?? this.durationDays,
      leadNotificationHours:
          leadNotificationHours ?? this.leadNotificationHours,
      description: description ?? this.description,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (titleAr.present) {
      map['title_ar'] = Variable<String>(titleAr.value);
    }
    if (titleEn.present) {
      map['title_en'] = Variable<String>(titleEn.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (hijriMonth.present) {
      map['hijri_month'] = Variable<int>(hijriMonth.value);
    }
    if (hijriDay.present) {
      map['hijri_day'] = Variable<int>(hijriDay.value);
    }
    if (durationDays.present) {
      map['duration_days'] = Variable<int>(durationDays.value);
    }
    if (leadNotificationHours.present) {
      map['lead_notification_hours'] =
          Variable<int>(leadNotificationHours.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IslamicEventsCompanion(')
          ..write('id: $id, ')
          ..write('titleAr: $titleAr, ')
          ..write('titleEn: $titleEn, ')
          ..write('eventType: $eventType, ')
          ..write('hijriMonth: $hijriMonth, ')
          ..write('hijriDay: $hijriDay, ')
          ..write('durationDays: $durationDays, ')
          ..write('leadNotificationHours: $leadNotificationHours, ')
          ..write('description: $description, ')
          ..write('isEnabled: $isEnabled')
          ..write(')'))
        .toString();
  }
}

class $UserFastingLogsTable extends UserFastingLogs
    with TableInfo<$UserFastingLogsTable, UserFastingLogData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserFastingLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _gregorianDateMeta =
      const VerificationMeta('gregorianDate');
  @override
  late final GeneratedColumn<DateTime> gregorianDate =
      GeneratedColumn<DateTime>('gregorian_date', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _eventIdMeta =
      const VerificationMeta('eventId');
  @override
  late final GeneratedColumn<int> eventId = GeneratedColumn<int>(
      'event_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES islamic_events (id) ON DELETE SET NULL'));
  static const VerificationMeta _fastingTypeMeta =
      const VerificationMeta('fastingType');
  @override
  late final GeneratedColumn<String> fastingType = GeneratedColumn<String>(
      'fasting_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('PLANNED'));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, gregorianDate, eventId, fastingType, status, notes, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_fasting_logs';
  @override
  VerificationContext validateIntegrity(Insertable<UserFastingLogData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('gregorian_date')) {
      context.handle(
          _gregorianDateMeta,
          gregorianDate.isAcceptableOrUnknown(
              data['gregorian_date']!, _gregorianDateMeta));
    } else if (isInserting) {
      context.missing(_gregorianDateMeta);
    }
    if (data.containsKey('event_id')) {
      context.handle(_eventIdMeta,
          eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta));
    }
    if (data.containsKey('fasting_type')) {
      context.handle(
          _fastingTypeMeta,
          fastingType.isAcceptableOrUnknown(
              data['fasting_type']!, _fastingTypeMeta));
    } else if (isInserting) {
      context.missing(_fastingTypeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserFastingLogData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserFastingLogData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      gregorianDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}gregorian_date'])!,
      eventId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}event_id']),
      fastingType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}fasting_type'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $UserFastingLogsTable createAlias(String alias) {
    return $UserFastingLogsTable(attachedDatabase, alias);
  }
}

class UserFastingLogData extends DataClass
    implements Insertable<UserFastingLogData> {
  final int id;
  final DateTime gregorianDate;
  final int? eventId;
  final String fastingType;
  final String status;
  final String? notes;
  final DateTime createdAt;
  const UserFastingLogData(
      {required this.id,
      required this.gregorianDate,
      this.eventId,
      required this.fastingType,
      required this.status,
      this.notes,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['gregorian_date'] = Variable<DateTime>(gregorianDate);
    if (!nullToAbsent || eventId != null) {
      map['event_id'] = Variable<int>(eventId);
    }
    map['fasting_type'] = Variable<String>(fastingType);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  UserFastingLogsCompanion toCompanion(bool nullToAbsent) {
    return UserFastingLogsCompanion(
      id: Value(id),
      gregorianDate: Value(gregorianDate),
      eventId: eventId == null && nullToAbsent
          ? const Value.absent()
          : Value(eventId),
      fastingType: Value(fastingType),
      status: Value(status),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory UserFastingLogData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserFastingLogData(
      id: serializer.fromJson<int>(json['id']),
      gregorianDate: serializer.fromJson<DateTime>(json['gregorianDate']),
      eventId: serializer.fromJson<int?>(json['eventId']),
      fastingType: serializer.fromJson<String>(json['fastingType']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gregorianDate': serializer.toJson<DateTime>(gregorianDate),
      'eventId': serializer.toJson<int?>(eventId),
      'fastingType': serializer.toJson<String>(fastingType),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  UserFastingLogData copyWith(
          {int? id,
          DateTime? gregorianDate,
          Value<int?> eventId = const Value.absent(),
          String? fastingType,
          String? status,
          Value<String?> notes = const Value.absent(),
          DateTime? createdAt}) =>
      UserFastingLogData(
        id: id ?? this.id,
        gregorianDate: gregorianDate ?? this.gregorianDate,
        eventId: eventId.present ? eventId.value : this.eventId,
        fastingType: fastingType ?? this.fastingType,
        status: status ?? this.status,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
      );
  UserFastingLogData copyWithCompanion(UserFastingLogsCompanion data) {
    return UserFastingLogData(
      id: data.id.present ? data.id.value : this.id,
      gregorianDate: data.gregorianDate.present
          ? data.gregorianDate.value
          : this.gregorianDate,
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      fastingType:
          data.fastingType.present ? data.fastingType.value : this.fastingType,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserFastingLogData(')
          ..write('id: $id, ')
          ..write('gregorianDate: $gregorianDate, ')
          ..write('eventId: $eventId, ')
          ..write('fastingType: $fastingType, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, gregorianDate, eventId, fastingType, status, notes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserFastingLogData &&
          other.id == this.id &&
          other.gregorianDate == this.gregorianDate &&
          other.eventId == this.eventId &&
          other.fastingType == this.fastingType &&
          other.status == this.status &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class UserFastingLogsCompanion extends UpdateCompanion<UserFastingLogData> {
  final Value<int> id;
  final Value<DateTime> gregorianDate;
  final Value<int?> eventId;
  final Value<String> fastingType;
  final Value<String> status;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const UserFastingLogsCompanion({
    this.id = const Value.absent(),
    this.gregorianDate = const Value.absent(),
    this.eventId = const Value.absent(),
    this.fastingType = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  UserFastingLogsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime gregorianDate,
    this.eventId = const Value.absent(),
    required String fastingType,
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : gregorianDate = Value(gregorianDate),
        fastingType = Value(fastingType);
  static Insertable<UserFastingLogData> custom({
    Expression<int>? id,
    Expression<DateTime>? gregorianDate,
    Expression<int>? eventId,
    Expression<String>? fastingType,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gregorianDate != null) 'gregorian_date': gregorianDate,
      if (eventId != null) 'event_id': eventId,
      if (fastingType != null) 'fasting_type': fastingType,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  UserFastingLogsCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? gregorianDate,
      Value<int?>? eventId,
      Value<String>? fastingType,
      Value<String>? status,
      Value<String?>? notes,
      Value<DateTime>? createdAt}) {
    return UserFastingLogsCompanion(
      id: id ?? this.id,
      gregorianDate: gregorianDate ?? this.gregorianDate,
      eventId: eventId ?? this.eventId,
      fastingType: fastingType ?? this.fastingType,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gregorianDate.present) {
      map['gregorian_date'] = Variable<DateTime>(gregorianDate.value);
    }
    if (eventId.present) {
      map['event_id'] = Variable<int>(eventId.value);
    }
    if (fastingType.present) {
      map['fasting_type'] = Variable<String>(fastingType.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserFastingLogsCompanion(')
          ..write('id: $id, ')
          ..write('gregorianDate: $gregorianDate, ')
          ..write('eventId: $eventId, ')
          ..write('fastingType: $fastingType, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $MedicationsTable extends Medications
    with TableInfo<$MedicationsTable, MedicationData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _tradeNameMeta =
      const VerificationMeta('tradeName');
  @override
  late final GeneratedColumn<String> tradeName = GeneratedColumn<String>(
      'trade_name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 150),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _genericNameMeta =
      const VerificationMeta('genericName');
  @override
  late final GeneratedColumn<String> genericName = GeneratedColumn<String>(
      'generic_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dosageFormMeta =
      const VerificationMeta('dosageForm');
  @override
  late final GeneratedColumn<String> dosageForm = GeneratedColumn<String>(
      'dosage_form', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _strengthValueMeta =
      const VerificationMeta('strengthValue');
  @override
  late final GeneratedColumn<double> strengthValue = GeneratedColumn<double>(
      'strength_value', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _strengthUnitMeta =
      const VerificationMeta('strengthUnit');
  @override
  late final GeneratedColumn<String> strengthUnit = GeneratedColumn<String>(
      'strength_unit', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _currentStockMeta =
      const VerificationMeta('currentStock');
  @override
  late final GeneratedColumn<int> currentStock = GeneratedColumn<int>(
      'current_stock', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lowStockThresholdMeta =
      const VerificationMeta('lowStockThreshold');
  @override
  late final GeneratedColumn<int> lowStockThreshold = GeneratedColumn<int>(
      'low_stock_threshold', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(5));
  static const VerificationMeta _isCriticalReminderMeta =
      const VerificationMeta('isCriticalReminder');
  @override
  late final GeneratedColumn<bool> isCriticalReminder = GeneratedColumn<bool>(
      'is_critical_reminder', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_critical_reminder" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _instructionsMeta =
      const VerificationMeta('instructions');
  @override
  late final GeneratedColumn<String> instructions = GeneratedColumn<String>(
      'instructions', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        tradeName,
        genericName,
        dosageForm,
        strengthValue,
        strengthUnit,
        currentStock,
        lowStockThreshold,
        isCriticalReminder,
        instructions,
        isActive,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medications';
  @override
  VerificationContext validateIntegrity(Insertable<MedicationData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('trade_name')) {
      context.handle(_tradeNameMeta,
          tradeName.isAcceptableOrUnknown(data['trade_name']!, _tradeNameMeta));
    } else if (isInserting) {
      context.missing(_tradeNameMeta);
    }
    if (data.containsKey('generic_name')) {
      context.handle(
          _genericNameMeta,
          genericName.isAcceptableOrUnknown(
              data['generic_name']!, _genericNameMeta));
    }
    if (data.containsKey('dosage_form')) {
      context.handle(
          _dosageFormMeta,
          dosageForm.isAcceptableOrUnknown(
              data['dosage_form']!, _dosageFormMeta));
    } else if (isInserting) {
      context.missing(_dosageFormMeta);
    }
    if (data.containsKey('strength_value')) {
      context.handle(
          _strengthValueMeta,
          strengthValue.isAcceptableOrUnknown(
              data['strength_value']!, _strengthValueMeta));
    } else if (isInserting) {
      context.missing(_strengthValueMeta);
    }
    if (data.containsKey('strength_unit')) {
      context.handle(
          _strengthUnitMeta,
          strengthUnit.isAcceptableOrUnknown(
              data['strength_unit']!, _strengthUnitMeta));
    } else if (isInserting) {
      context.missing(_strengthUnitMeta);
    }
    if (data.containsKey('current_stock')) {
      context.handle(
          _currentStockMeta,
          currentStock.isAcceptableOrUnknown(
              data['current_stock']!, _currentStockMeta));
    }
    if (data.containsKey('low_stock_threshold')) {
      context.handle(
          _lowStockThresholdMeta,
          lowStockThreshold.isAcceptableOrUnknown(
              data['low_stock_threshold']!, _lowStockThresholdMeta));
    }
    if (data.containsKey('is_critical_reminder')) {
      context.handle(
          _isCriticalReminderMeta,
          isCriticalReminder.isAcceptableOrUnknown(
              data['is_critical_reminder']!, _isCriticalReminderMeta));
    }
    if (data.containsKey('instructions')) {
      context.handle(
          _instructionsMeta,
          instructions.isAcceptableOrUnknown(
              data['instructions']!, _instructionsMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicationData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicationData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      tradeName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}trade_name'])!,
      genericName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}generic_name']),
      dosageForm: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}dosage_form'])!,
      strengthValue: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}strength_value'])!,
      strengthUnit: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}strength_unit'])!,
      currentStock: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}current_stock'])!,
      lowStockThreshold: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}low_stock_threshold'])!,
      isCriticalReminder: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}is_critical_reminder'])!,
      instructions: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}instructions']),
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $MedicationsTable createAlias(String alias) {
    return $MedicationsTable(attachedDatabase, alias);
  }
}

class MedicationData extends DataClass implements Insertable<MedicationData> {
  final int id;
  final String tradeName;
  final String? genericName;
  final String dosageForm;
  final double strengthValue;
  final String strengthUnit;
  final int currentStock;
  final int lowStockThreshold;
  final bool isCriticalReminder;
  final String? instructions;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const MedicationData(
      {required this.id,
      required this.tradeName,
      this.genericName,
      required this.dosageForm,
      required this.strengthValue,
      required this.strengthUnit,
      required this.currentStock,
      required this.lowStockThreshold,
      required this.isCriticalReminder,
      this.instructions,
      required this.isActive,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['trade_name'] = Variable<String>(tradeName);
    if (!nullToAbsent || genericName != null) {
      map['generic_name'] = Variable<String>(genericName);
    }
    map['dosage_form'] = Variable<String>(dosageForm);
    map['strength_value'] = Variable<double>(strengthValue);
    map['strength_unit'] = Variable<String>(strengthUnit);
    map['current_stock'] = Variable<int>(currentStock);
    map['low_stock_threshold'] = Variable<int>(lowStockThreshold);
    map['is_critical_reminder'] = Variable<bool>(isCriticalReminder);
    if (!nullToAbsent || instructions != null) {
      map['instructions'] = Variable<String>(instructions);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MedicationsCompanion toCompanion(bool nullToAbsent) {
    return MedicationsCompanion(
      id: Value(id),
      tradeName: Value(tradeName),
      genericName: genericName == null && nullToAbsent
          ? const Value.absent()
          : Value(genericName),
      dosageForm: Value(dosageForm),
      strengthValue: Value(strengthValue),
      strengthUnit: Value(strengthUnit),
      currentStock: Value(currentStock),
      lowStockThreshold: Value(lowStockThreshold),
      isCriticalReminder: Value(isCriticalReminder),
      instructions: instructions == null && nullToAbsent
          ? const Value.absent()
          : Value(instructions),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MedicationData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicationData(
      id: serializer.fromJson<int>(json['id']),
      tradeName: serializer.fromJson<String>(json['tradeName']),
      genericName: serializer.fromJson<String?>(json['genericName']),
      dosageForm: serializer.fromJson<String>(json['dosageForm']),
      strengthValue: serializer.fromJson<double>(json['strengthValue']),
      strengthUnit: serializer.fromJson<String>(json['strengthUnit']),
      currentStock: serializer.fromJson<int>(json['currentStock']),
      lowStockThreshold: serializer.fromJson<int>(json['lowStockThreshold']),
      isCriticalReminder: serializer.fromJson<bool>(json['isCriticalReminder']),
      instructions: serializer.fromJson<String?>(json['instructions']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'tradeName': serializer.toJson<String>(tradeName),
      'genericName': serializer.toJson<String?>(genericName),
      'dosageForm': serializer.toJson<String>(dosageForm),
      'strengthValue': serializer.toJson<double>(strengthValue),
      'strengthUnit': serializer.toJson<String>(strengthUnit),
      'currentStock': serializer.toJson<int>(currentStock),
      'lowStockThreshold': serializer.toJson<int>(lowStockThreshold),
      'isCriticalReminder': serializer.toJson<bool>(isCriticalReminder),
      'instructions': serializer.toJson<String?>(instructions),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  MedicationData copyWith(
          {int? id,
          String? tradeName,
          Value<String?> genericName = const Value.absent(),
          String? dosageForm,
          double? strengthValue,
          String? strengthUnit,
          int? currentStock,
          int? lowStockThreshold,
          bool? isCriticalReminder,
          Value<String?> instructions = const Value.absent(),
          bool? isActive,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      MedicationData(
        id: id ?? this.id,
        tradeName: tradeName ?? this.tradeName,
        genericName: genericName.present ? genericName.value : this.genericName,
        dosageForm: dosageForm ?? this.dosageForm,
        strengthValue: strengthValue ?? this.strengthValue,
        strengthUnit: strengthUnit ?? this.strengthUnit,
        currentStock: currentStock ?? this.currentStock,
        lowStockThreshold: lowStockThreshold ?? this.lowStockThreshold,
        isCriticalReminder: isCriticalReminder ?? this.isCriticalReminder,
        instructions:
            instructions.present ? instructions.value : this.instructions,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  MedicationData copyWithCompanion(MedicationsCompanion data) {
    return MedicationData(
      id: data.id.present ? data.id.value : this.id,
      tradeName: data.tradeName.present ? data.tradeName.value : this.tradeName,
      genericName:
          data.genericName.present ? data.genericName.value : this.genericName,
      dosageForm:
          data.dosageForm.present ? data.dosageForm.value : this.dosageForm,
      strengthValue: data.strengthValue.present
          ? data.strengthValue.value
          : this.strengthValue,
      strengthUnit: data.strengthUnit.present
          ? data.strengthUnit.value
          : this.strengthUnit,
      currentStock: data.currentStock.present
          ? data.currentStock.value
          : this.currentStock,
      lowStockThreshold: data.lowStockThreshold.present
          ? data.lowStockThreshold.value
          : this.lowStockThreshold,
      isCriticalReminder: data.isCriticalReminder.present
          ? data.isCriticalReminder.value
          : this.isCriticalReminder,
      instructions: data.instructions.present
          ? data.instructions.value
          : this.instructions,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedicationData(')
          ..write('id: $id, ')
          ..write('tradeName: $tradeName, ')
          ..write('genericName: $genericName, ')
          ..write('dosageForm: $dosageForm, ')
          ..write('strengthValue: $strengthValue, ')
          ..write('strengthUnit: $strengthUnit, ')
          ..write('currentStock: $currentStock, ')
          ..write('lowStockThreshold: $lowStockThreshold, ')
          ..write('isCriticalReminder: $isCriticalReminder, ')
          ..write('instructions: $instructions, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      tradeName,
      genericName,
      dosageForm,
      strengthValue,
      strengthUnit,
      currentStock,
      lowStockThreshold,
      isCriticalReminder,
      instructions,
      isActive,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicationData &&
          other.id == this.id &&
          other.tradeName == this.tradeName &&
          other.genericName == this.genericName &&
          other.dosageForm == this.dosageForm &&
          other.strengthValue == this.strengthValue &&
          other.strengthUnit == this.strengthUnit &&
          other.currentStock == this.currentStock &&
          other.lowStockThreshold == this.lowStockThreshold &&
          other.isCriticalReminder == this.isCriticalReminder &&
          other.instructions == this.instructions &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MedicationsCompanion extends UpdateCompanion<MedicationData> {
  final Value<int> id;
  final Value<String> tradeName;
  final Value<String?> genericName;
  final Value<String> dosageForm;
  final Value<double> strengthValue;
  final Value<String> strengthUnit;
  final Value<int> currentStock;
  final Value<int> lowStockThreshold;
  final Value<bool> isCriticalReminder;
  final Value<String?> instructions;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const MedicationsCompanion({
    this.id = const Value.absent(),
    this.tradeName = const Value.absent(),
    this.genericName = const Value.absent(),
    this.dosageForm = const Value.absent(),
    this.strengthValue = const Value.absent(),
    this.strengthUnit = const Value.absent(),
    this.currentStock = const Value.absent(),
    this.lowStockThreshold = const Value.absent(),
    this.isCriticalReminder = const Value.absent(),
    this.instructions = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MedicationsCompanion.insert({
    this.id = const Value.absent(),
    required String tradeName,
    this.genericName = const Value.absent(),
    required String dosageForm,
    required double strengthValue,
    required String strengthUnit,
    this.currentStock = const Value.absent(),
    this.lowStockThreshold = const Value.absent(),
    this.isCriticalReminder = const Value.absent(),
    this.instructions = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : tradeName = Value(tradeName),
        dosageForm = Value(dosageForm),
        strengthValue = Value(strengthValue),
        strengthUnit = Value(strengthUnit);
  static Insertable<MedicationData> custom({
    Expression<int>? id,
    Expression<String>? tradeName,
    Expression<String>? genericName,
    Expression<String>? dosageForm,
    Expression<double>? strengthValue,
    Expression<String>? strengthUnit,
    Expression<int>? currentStock,
    Expression<int>? lowStockThreshold,
    Expression<bool>? isCriticalReminder,
    Expression<String>? instructions,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tradeName != null) 'trade_name': tradeName,
      if (genericName != null) 'generic_name': genericName,
      if (dosageForm != null) 'dosage_form': dosageForm,
      if (strengthValue != null) 'strength_value': strengthValue,
      if (strengthUnit != null) 'strength_unit': strengthUnit,
      if (currentStock != null) 'current_stock': currentStock,
      if (lowStockThreshold != null) 'low_stock_threshold': lowStockThreshold,
      if (isCriticalReminder != null)
        'is_critical_reminder': isCriticalReminder,
      if (instructions != null) 'instructions': instructions,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MedicationsCompanion copyWith(
      {Value<int>? id,
      Value<String>? tradeName,
      Value<String?>? genericName,
      Value<String>? dosageForm,
      Value<double>? strengthValue,
      Value<String>? strengthUnit,
      Value<int>? currentStock,
      Value<int>? lowStockThreshold,
      Value<bool>? isCriticalReminder,
      Value<String?>? instructions,
      Value<bool>? isActive,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return MedicationsCompanion(
      id: id ?? this.id,
      tradeName: tradeName ?? this.tradeName,
      genericName: genericName ?? this.genericName,
      dosageForm: dosageForm ?? this.dosageForm,
      strengthValue: strengthValue ?? this.strengthValue,
      strengthUnit: strengthUnit ?? this.strengthUnit,
      currentStock: currentStock ?? this.currentStock,
      lowStockThreshold: lowStockThreshold ?? this.lowStockThreshold,
      isCriticalReminder: isCriticalReminder ?? this.isCriticalReminder,
      instructions: instructions ?? this.instructions,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tradeName.present) {
      map['trade_name'] = Variable<String>(tradeName.value);
    }
    if (genericName.present) {
      map['generic_name'] = Variable<String>(genericName.value);
    }
    if (dosageForm.present) {
      map['dosage_form'] = Variable<String>(dosageForm.value);
    }
    if (strengthValue.present) {
      map['strength_value'] = Variable<double>(strengthValue.value);
    }
    if (strengthUnit.present) {
      map['strength_unit'] = Variable<String>(strengthUnit.value);
    }
    if (currentStock.present) {
      map['current_stock'] = Variable<int>(currentStock.value);
    }
    if (lowStockThreshold.present) {
      map['low_stock_threshold'] = Variable<int>(lowStockThreshold.value);
    }
    if (isCriticalReminder.present) {
      map['is_critical_reminder'] = Variable<bool>(isCriticalReminder.value);
    }
    if (instructions.present) {
      map['instructions'] = Variable<String>(instructions.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicationsCompanion(')
          ..write('id: $id, ')
          ..write('tradeName: $tradeName, ')
          ..write('genericName: $genericName, ')
          ..write('dosageForm: $dosageForm, ')
          ..write('strengthValue: $strengthValue, ')
          ..write('strengthUnit: $strengthUnit, ')
          ..write('currentStock: $currentStock, ')
          ..write('lowStockThreshold: $lowStockThreshold, ')
          ..write('isCriticalReminder: $isCriticalReminder, ')
          ..write('instructions: $instructions, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $MedicationSchedulesTable extends MedicationSchedules
    with TableInfo<$MedicationSchedulesTable, MedicationScheduleData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicationSchedulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _medicationIdMeta =
      const VerificationMeta('medicationId');
  @override
  late final GeneratedColumn<int> medicationId = GeneratedColumn<int>(
      'medication_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES medications (id) ON DELETE CASCADE'));
  static const VerificationMeta _timingReferenceMeta =
      const VerificationMeta('timingReference');
  @override
  late final GeneratedColumn<String> timingReference = GeneratedColumn<String>(
      'timing_reference', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _offsetMinutesMeta =
      const VerificationMeta('offsetMinutes');
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
      'offset_minutes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _exactTimeFallbackMeta =
      const VerificationMeta('exactTimeFallback');
  @override
  late final GeneratedColumn<String> exactTimeFallback =
      GeneratedColumn<String>('exact_time_fallback', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _daysOfWeekBitmaskMeta =
      const VerificationMeta('daysOfWeekBitmask');
  @override
  late final GeneratedColumn<int> daysOfWeekBitmask = GeneratedColumn<int>(
      'days_of_week_bitmask', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(127));
  static const VerificationMeta _doseQuantityMeta =
      const VerificationMeta('doseQuantity');
  @override
  late final GeneratedColumn<double> doseQuantity = GeneratedColumn<double>(
      'dose_quantity', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(1.0));
  static const VerificationMeta _mealRelationMeta =
      const VerificationMeta('mealRelation');
  @override
  late final GeneratedColumn<String> mealRelation = GeneratedColumn<String>(
      'meal_relation', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('NONE'));
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
      'start_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _endDateMeta =
      const VerificationMeta('endDate');
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
      'end_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        medicationId,
        timingReference,
        offsetMinutes,
        exactTimeFallback,
        daysOfWeekBitmask,
        doseQuantity,
        mealRelation,
        startDate,
        endDate
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medication_schedules';
  @override
  VerificationContext validateIntegrity(
      Insertable<MedicationScheduleData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('medication_id')) {
      context.handle(
          _medicationIdMeta,
          medicationId.isAcceptableOrUnknown(
              data['medication_id']!, _medicationIdMeta));
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('timing_reference')) {
      context.handle(
          _timingReferenceMeta,
          timingReference.isAcceptableOrUnknown(
              data['timing_reference']!, _timingReferenceMeta));
    } else if (isInserting) {
      context.missing(_timingReferenceMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
          _offsetMinutesMeta,
          offsetMinutes.isAcceptableOrUnknown(
              data['offset_minutes']!, _offsetMinutesMeta));
    }
    if (data.containsKey('exact_time_fallback')) {
      context.handle(
          _exactTimeFallbackMeta,
          exactTimeFallback.isAcceptableOrUnknown(
              data['exact_time_fallback']!, _exactTimeFallbackMeta));
    }
    if (data.containsKey('days_of_week_bitmask')) {
      context.handle(
          _daysOfWeekBitmaskMeta,
          daysOfWeekBitmask.isAcceptableOrUnknown(
              data['days_of_week_bitmask']!, _daysOfWeekBitmaskMeta));
    }
    if (data.containsKey('dose_quantity')) {
      context.handle(
          _doseQuantityMeta,
          doseQuantity.isAcceptableOrUnknown(
              data['dose_quantity']!, _doseQuantityMeta));
    }
    if (data.containsKey('meal_relation')) {
      context.handle(
          _mealRelationMeta,
          mealRelation.isAcceptableOrUnknown(
              data['meal_relation']!, _mealRelationMeta));
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(_endDateMeta,
          endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicationScheduleData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicationScheduleData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      medicationId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}medication_id'])!,
      timingReference: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}timing_reference'])!,
      offsetMinutes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}offset_minutes'])!,
      exactTimeFallback: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}exact_time_fallback']),
      daysOfWeekBitmask: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}days_of_week_bitmask'])!,
      doseQuantity: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}dose_quantity'])!,
      mealRelation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}meal_relation'])!,
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_date'])!,
      endDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end_date']),
    );
  }

  @override
  $MedicationSchedulesTable createAlias(String alias) {
    return $MedicationSchedulesTable(attachedDatabase, alias);
  }
}

class MedicationScheduleData extends DataClass
    implements Insertable<MedicationScheduleData> {
  final int id;
  final int medicationId;
  final String timingReference;
  final int offsetMinutes;
  final String? exactTimeFallback;
  final int daysOfWeekBitmask;
  final double doseQuantity;
  final String mealRelation;
  final DateTime startDate;
  final DateTime? endDate;
  const MedicationScheduleData(
      {required this.id,
      required this.medicationId,
      required this.timingReference,
      required this.offsetMinutes,
      this.exactTimeFallback,
      required this.daysOfWeekBitmask,
      required this.doseQuantity,
      required this.mealRelation,
      required this.startDate,
      this.endDate});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['medication_id'] = Variable<int>(medicationId);
    map['timing_reference'] = Variable<String>(timingReference);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    if (!nullToAbsent || exactTimeFallback != null) {
      map['exact_time_fallback'] = Variable<String>(exactTimeFallback);
    }
    map['days_of_week_bitmask'] = Variable<int>(daysOfWeekBitmask);
    map['dose_quantity'] = Variable<double>(doseQuantity);
    map['meal_relation'] = Variable<String>(mealRelation);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    return map;
  }

  MedicationSchedulesCompanion toCompanion(bool nullToAbsent) {
    return MedicationSchedulesCompanion(
      id: Value(id),
      medicationId: Value(medicationId),
      timingReference: Value(timingReference),
      offsetMinutes: Value(offsetMinutes),
      exactTimeFallback: exactTimeFallback == null && nullToAbsent
          ? const Value.absent()
          : Value(exactTimeFallback),
      daysOfWeekBitmask: Value(daysOfWeekBitmask),
      doseQuantity: Value(doseQuantity),
      mealRelation: Value(mealRelation),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
    );
  }

  factory MedicationScheduleData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicationScheduleData(
      id: serializer.fromJson<int>(json['id']),
      medicationId: serializer.fromJson<int>(json['medicationId']),
      timingReference: serializer.fromJson<String>(json['timingReference']),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
      exactTimeFallback:
          serializer.fromJson<String?>(json['exactTimeFallback']),
      daysOfWeekBitmask: serializer.fromJson<int>(json['daysOfWeekBitmask']),
      doseQuantity: serializer.fromJson<double>(json['doseQuantity']),
      mealRelation: serializer.fromJson<String>(json['mealRelation']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'medicationId': serializer.toJson<int>(medicationId),
      'timingReference': serializer.toJson<String>(timingReference),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
      'exactTimeFallback': serializer.toJson<String?>(exactTimeFallback),
      'daysOfWeekBitmask': serializer.toJson<int>(daysOfWeekBitmask),
      'doseQuantity': serializer.toJson<double>(doseQuantity),
      'mealRelation': serializer.toJson<String>(mealRelation),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
    };
  }

  MedicationScheduleData copyWith(
          {int? id,
          int? medicationId,
          String? timingReference,
          int? offsetMinutes,
          Value<String?> exactTimeFallback = const Value.absent(),
          int? daysOfWeekBitmask,
          double? doseQuantity,
          String? mealRelation,
          DateTime? startDate,
          Value<DateTime?> endDate = const Value.absent()}) =>
      MedicationScheduleData(
        id: id ?? this.id,
        medicationId: medicationId ?? this.medicationId,
        timingReference: timingReference ?? this.timingReference,
        offsetMinutes: offsetMinutes ?? this.offsetMinutes,
        exactTimeFallback: exactTimeFallback.present
            ? exactTimeFallback.value
            : this.exactTimeFallback,
        daysOfWeekBitmask: daysOfWeekBitmask ?? this.daysOfWeekBitmask,
        doseQuantity: doseQuantity ?? this.doseQuantity,
        mealRelation: mealRelation ?? this.mealRelation,
        startDate: startDate ?? this.startDate,
        endDate: endDate.present ? endDate.value : this.endDate,
      );
  MedicationScheduleData copyWithCompanion(MedicationSchedulesCompanion data) {
    return MedicationScheduleData(
      id: data.id.present ? data.id.value : this.id,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      timingReference: data.timingReference.present
          ? data.timingReference.value
          : this.timingReference,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      exactTimeFallback: data.exactTimeFallback.present
          ? data.exactTimeFallback.value
          : this.exactTimeFallback,
      daysOfWeekBitmask: data.daysOfWeekBitmask.present
          ? data.daysOfWeekBitmask.value
          : this.daysOfWeekBitmask,
      doseQuantity: data.doseQuantity.present
          ? data.doseQuantity.value
          : this.doseQuantity,
      mealRelation: data.mealRelation.present
          ? data.mealRelation.value
          : this.mealRelation,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedicationScheduleData(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('timingReference: $timingReference, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('exactTimeFallback: $exactTimeFallback, ')
          ..write('daysOfWeekBitmask: $daysOfWeekBitmask, ')
          ..write('doseQuantity: $doseQuantity, ')
          ..write('mealRelation: $mealRelation, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      medicationId,
      timingReference,
      offsetMinutes,
      exactTimeFallback,
      daysOfWeekBitmask,
      doseQuantity,
      mealRelation,
      startDate,
      endDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicationScheduleData &&
          other.id == this.id &&
          other.medicationId == this.medicationId &&
          other.timingReference == this.timingReference &&
          other.offsetMinutes == this.offsetMinutes &&
          other.exactTimeFallback == this.exactTimeFallback &&
          other.daysOfWeekBitmask == this.daysOfWeekBitmask &&
          other.doseQuantity == this.doseQuantity &&
          other.mealRelation == this.mealRelation &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate);
}

class MedicationSchedulesCompanion
    extends UpdateCompanion<MedicationScheduleData> {
  final Value<int> id;
  final Value<int> medicationId;
  final Value<String> timingReference;
  final Value<int> offsetMinutes;
  final Value<String?> exactTimeFallback;
  final Value<int> daysOfWeekBitmask;
  final Value<double> doseQuantity;
  final Value<String> mealRelation;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  const MedicationSchedulesCompanion({
    this.id = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.timingReference = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.exactTimeFallback = const Value.absent(),
    this.daysOfWeekBitmask = const Value.absent(),
    this.doseQuantity = const Value.absent(),
    this.mealRelation = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
  });
  MedicationSchedulesCompanion.insert({
    this.id = const Value.absent(),
    required int medicationId,
    required String timingReference,
    this.offsetMinutes = const Value.absent(),
    this.exactTimeFallback = const Value.absent(),
    this.daysOfWeekBitmask = const Value.absent(),
    this.doseQuantity = const Value.absent(),
    this.mealRelation = const Value.absent(),
    required DateTime startDate,
    this.endDate = const Value.absent(),
  })  : medicationId = Value(medicationId),
        timingReference = Value(timingReference),
        startDate = Value(startDate);
  static Insertable<MedicationScheduleData> custom({
    Expression<int>? id,
    Expression<int>? medicationId,
    Expression<String>? timingReference,
    Expression<int>? offsetMinutes,
    Expression<String>? exactTimeFallback,
    Expression<int>? daysOfWeekBitmask,
    Expression<double>? doseQuantity,
    Expression<String>? mealRelation,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (medicationId != null) 'medication_id': medicationId,
      if (timingReference != null) 'timing_reference': timingReference,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (exactTimeFallback != null) 'exact_time_fallback': exactTimeFallback,
      if (daysOfWeekBitmask != null) 'days_of_week_bitmask': daysOfWeekBitmask,
      if (doseQuantity != null) 'dose_quantity': doseQuantity,
      if (mealRelation != null) 'meal_relation': mealRelation,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
    });
  }

  MedicationSchedulesCompanion copyWith(
      {Value<int>? id,
      Value<int>? medicationId,
      Value<String>? timingReference,
      Value<int>? offsetMinutes,
      Value<String?>? exactTimeFallback,
      Value<int>? daysOfWeekBitmask,
      Value<double>? doseQuantity,
      Value<String>? mealRelation,
      Value<DateTime>? startDate,
      Value<DateTime?>? endDate}) {
    return MedicationSchedulesCompanion(
      id: id ?? this.id,
      medicationId: medicationId ?? this.medicationId,
      timingReference: timingReference ?? this.timingReference,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      exactTimeFallback: exactTimeFallback ?? this.exactTimeFallback,
      daysOfWeekBitmask: daysOfWeekBitmask ?? this.daysOfWeekBitmask,
      doseQuantity: doseQuantity ?? this.doseQuantity,
      mealRelation: mealRelation ?? this.mealRelation,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<int>(medicationId.value);
    }
    if (timingReference.present) {
      map['timing_reference'] = Variable<String>(timingReference.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (exactTimeFallback.present) {
      map['exact_time_fallback'] = Variable<String>(exactTimeFallback.value);
    }
    if (daysOfWeekBitmask.present) {
      map['days_of_week_bitmask'] = Variable<int>(daysOfWeekBitmask.value);
    }
    if (doseQuantity.present) {
      map['dose_quantity'] = Variable<double>(doseQuantity.value);
    }
    if (mealRelation.present) {
      map['meal_relation'] = Variable<String>(mealRelation.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicationSchedulesCompanion(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('timingReference: $timingReference, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('exactTimeFallback: $exactTimeFallback, ')
          ..write('daysOfWeekBitmask: $daysOfWeekBitmask, ')
          ..write('doseQuantity: $doseQuantity, ')
          ..write('mealRelation: $mealRelation, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate')
          ..write(')'))
        .toString();
  }
}

class $DoseLogsTable extends DoseLogs
    with TableInfo<$DoseLogsTable, DoseLogData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DoseLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _medicationIdMeta =
      const VerificationMeta('medicationId');
  @override
  late final GeneratedColumn<int> medicationId = GeneratedColumn<int>(
      'medication_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES medications (id) ON DELETE CASCADE'));
  static const VerificationMeta _scheduleIdMeta =
      const VerificationMeta('scheduleId');
  @override
  late final GeneratedColumn<int> scheduleId = GeneratedColumn<int>(
      'schedule_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES medication_schedules (id) ON DELETE CASCADE'));
  static const VerificationMeta _scheduledTimeMeta =
      const VerificationMeta('scheduledTime');
  @override
  late final GeneratedColumn<DateTime> scheduledTime =
      GeneratedColumn<DateTime>('scheduled_time', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _actualTimeMeta =
      const VerificationMeta('actualTime');
  @override
  late final GeneratedColumn<DateTime> actualTime = GeneratedColumn<DateTime>(
      'actual_time', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('PENDING'));
  static const VerificationMeta _snoozeCountMeta =
      const VerificationMeta('snoozeCount');
  @override
  late final GeneratedColumn<int> snoozeCount = GeneratedColumn<int>(
      'snooze_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        medicationId,
        scheduleId,
        scheduledTime,
        actualTime,
        status,
        snoozeCount,
        notes
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dose_logs';
  @override
  VerificationContext validateIntegrity(Insertable<DoseLogData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('medication_id')) {
      context.handle(
          _medicationIdMeta,
          medicationId.isAcceptableOrUnknown(
              data['medication_id']!, _medicationIdMeta));
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('schedule_id')) {
      context.handle(
          _scheduleIdMeta,
          scheduleId.isAcceptableOrUnknown(
              data['schedule_id']!, _scheduleIdMeta));
    } else if (isInserting) {
      context.missing(_scheduleIdMeta);
    }
    if (data.containsKey('scheduled_time')) {
      context.handle(
          _scheduledTimeMeta,
          scheduledTime.isAcceptableOrUnknown(
              data['scheduled_time']!, _scheduledTimeMeta));
    } else if (isInserting) {
      context.missing(_scheduledTimeMeta);
    }
    if (data.containsKey('actual_time')) {
      context.handle(
          _actualTimeMeta,
          actualTime.isAcceptableOrUnknown(
              data['actual_time']!, _actualTimeMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('snooze_count')) {
      context.handle(
          _snoozeCountMeta,
          snoozeCount.isAcceptableOrUnknown(
              data['snooze_count']!, _snoozeCountMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DoseLogData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DoseLogData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      medicationId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}medication_id'])!,
      scheduleId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}schedule_id'])!,
      scheduledTime: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}scheduled_time'])!,
      actualTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}actual_time']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      snoozeCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}snooze_count'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
    );
  }

  @override
  $DoseLogsTable createAlias(String alias) {
    return $DoseLogsTable(attachedDatabase, alias);
  }
}

class DoseLogData extends DataClass implements Insertable<DoseLogData> {
  final int id;
  final int medicationId;
  final int scheduleId;
  final DateTime scheduledTime;
  final DateTime? actualTime;
  final String status;
  final int snoozeCount;
  final String? notes;
  const DoseLogData(
      {required this.id,
      required this.medicationId,
      required this.scheduleId,
      required this.scheduledTime,
      this.actualTime,
      required this.status,
      required this.snoozeCount,
      this.notes});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['medication_id'] = Variable<int>(medicationId);
    map['schedule_id'] = Variable<int>(scheduleId);
    map['scheduled_time'] = Variable<DateTime>(scheduledTime);
    if (!nullToAbsent || actualTime != null) {
      map['actual_time'] = Variable<DateTime>(actualTime);
    }
    map['status'] = Variable<String>(status);
    map['snooze_count'] = Variable<int>(snoozeCount);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  DoseLogsCompanion toCompanion(bool nullToAbsent) {
    return DoseLogsCompanion(
      id: Value(id),
      medicationId: Value(medicationId),
      scheduleId: Value(scheduleId),
      scheduledTime: Value(scheduledTime),
      actualTime: actualTime == null && nullToAbsent
          ? const Value.absent()
          : Value(actualTime),
      status: Value(status),
      snoozeCount: Value(snoozeCount),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
    );
  }

  factory DoseLogData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DoseLogData(
      id: serializer.fromJson<int>(json['id']),
      medicationId: serializer.fromJson<int>(json['medicationId']),
      scheduleId: serializer.fromJson<int>(json['scheduleId']),
      scheduledTime: serializer.fromJson<DateTime>(json['scheduledTime']),
      actualTime: serializer.fromJson<DateTime?>(json['actualTime']),
      status: serializer.fromJson<String>(json['status']),
      snoozeCount: serializer.fromJson<int>(json['snoozeCount']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'medicationId': serializer.toJson<int>(medicationId),
      'scheduleId': serializer.toJson<int>(scheduleId),
      'scheduledTime': serializer.toJson<DateTime>(scheduledTime),
      'actualTime': serializer.toJson<DateTime?>(actualTime),
      'status': serializer.toJson<String>(status),
      'snoozeCount': serializer.toJson<int>(snoozeCount),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  DoseLogData copyWith(
          {int? id,
          int? medicationId,
          int? scheduleId,
          DateTime? scheduledTime,
          Value<DateTime?> actualTime = const Value.absent(),
          String? status,
          int? snoozeCount,
          Value<String?> notes = const Value.absent()}) =>
      DoseLogData(
        id: id ?? this.id,
        medicationId: medicationId ?? this.medicationId,
        scheduleId: scheduleId ?? this.scheduleId,
        scheduledTime: scheduledTime ?? this.scheduledTime,
        actualTime: actualTime.present ? actualTime.value : this.actualTime,
        status: status ?? this.status,
        snoozeCount: snoozeCount ?? this.snoozeCount,
        notes: notes.present ? notes.value : this.notes,
      );
  DoseLogData copyWithCompanion(DoseLogsCompanion data) {
    return DoseLogData(
      id: data.id.present ? data.id.value : this.id,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      scheduleId:
          data.scheduleId.present ? data.scheduleId.value : this.scheduleId,
      scheduledTime: data.scheduledTime.present
          ? data.scheduledTime.value
          : this.scheduledTime,
      actualTime:
          data.actualTime.present ? data.actualTime.value : this.actualTime,
      status: data.status.present ? data.status.value : this.status,
      snoozeCount:
          data.snoozeCount.present ? data.snoozeCount.value : this.snoozeCount,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DoseLogData(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('scheduledTime: $scheduledTime, ')
          ..write('actualTime: $actualTime, ')
          ..write('status: $status, ')
          ..write('snoozeCount: $snoozeCount, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, medicationId, scheduleId, scheduledTime,
      actualTime, status, snoozeCount, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DoseLogData &&
          other.id == this.id &&
          other.medicationId == this.medicationId &&
          other.scheduleId == this.scheduleId &&
          other.scheduledTime == this.scheduledTime &&
          other.actualTime == this.actualTime &&
          other.status == this.status &&
          other.snoozeCount == this.snoozeCount &&
          other.notes == this.notes);
}

class DoseLogsCompanion extends UpdateCompanion<DoseLogData> {
  final Value<int> id;
  final Value<int> medicationId;
  final Value<int> scheduleId;
  final Value<DateTime> scheduledTime;
  final Value<DateTime?> actualTime;
  final Value<String> status;
  final Value<int> snoozeCount;
  final Value<String?> notes;
  const DoseLogsCompanion({
    this.id = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.scheduleId = const Value.absent(),
    this.scheduledTime = const Value.absent(),
    this.actualTime = const Value.absent(),
    this.status = const Value.absent(),
    this.snoozeCount = const Value.absent(),
    this.notes = const Value.absent(),
  });
  DoseLogsCompanion.insert({
    this.id = const Value.absent(),
    required int medicationId,
    required int scheduleId,
    required DateTime scheduledTime,
    this.actualTime = const Value.absent(),
    this.status = const Value.absent(),
    this.snoozeCount = const Value.absent(),
    this.notes = const Value.absent(),
  })  : medicationId = Value(medicationId),
        scheduleId = Value(scheduleId),
        scheduledTime = Value(scheduledTime);
  static Insertable<DoseLogData> custom({
    Expression<int>? id,
    Expression<int>? medicationId,
    Expression<int>? scheduleId,
    Expression<DateTime>? scheduledTime,
    Expression<DateTime>? actualTime,
    Expression<String>? status,
    Expression<int>? snoozeCount,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (medicationId != null) 'medication_id': medicationId,
      if (scheduleId != null) 'schedule_id': scheduleId,
      if (scheduledTime != null) 'scheduled_time': scheduledTime,
      if (actualTime != null) 'actual_time': actualTime,
      if (status != null) 'status': status,
      if (snoozeCount != null) 'snooze_count': snoozeCount,
      if (notes != null) 'notes': notes,
    });
  }

  DoseLogsCompanion copyWith(
      {Value<int>? id,
      Value<int>? medicationId,
      Value<int>? scheduleId,
      Value<DateTime>? scheduledTime,
      Value<DateTime?>? actualTime,
      Value<String>? status,
      Value<int>? snoozeCount,
      Value<String?>? notes}) {
    return DoseLogsCompanion(
      id: id ?? this.id,
      medicationId: medicationId ?? this.medicationId,
      scheduleId: scheduleId ?? this.scheduleId,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      actualTime: actualTime ?? this.actualTime,
      status: status ?? this.status,
      snoozeCount: snoozeCount ?? this.snoozeCount,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<int>(medicationId.value);
    }
    if (scheduleId.present) {
      map['schedule_id'] = Variable<int>(scheduleId.value);
    }
    if (scheduledTime.present) {
      map['scheduled_time'] = Variable<DateTime>(scheduledTime.value);
    }
    if (actualTime.present) {
      map['actual_time'] = Variable<DateTime>(actualTime.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (snoozeCount.present) {
      map['snooze_count'] = Variable<int>(snoozeCount.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DoseLogsCompanion(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('scheduledTime: $scheduledTime, ')
          ..write('actualTime: $actualTime, ')
          ..write('status: $status, ')
          ..write('snoozeCount: $snoozeCount, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $WasfatyPrescriptionsTable extends WasfatyPrescriptions
    with TableInfo<$WasfatyPrescriptionsTable, WasfatyPrescriptionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WasfatyPrescriptionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _prescriptionNumberMeta =
      const VerificationMeta('prescriptionNumber');
  @override
  late final GeneratedColumn<String> prescriptionNumber =
      GeneratedColumn<String>('prescription_number', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: true,
          defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _otpCodeMeta =
      const VerificationMeta('otpCode');
  @override
  late final GeneratedColumn<String> otpCode = GeneratedColumn<String>(
      'otp_code', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _nationalIdHashMeta =
      const VerificationMeta('nationalIdHash');
  @override
  late final GeneratedColumn<String> nationalIdHash = GeneratedColumn<String>(
      'national_id_hash', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _clinicOrHospitalNameMeta =
      const VerificationMeta('clinicOrHospitalName');
  @override
  late final GeneratedColumn<String> clinicOrHospitalName =
      GeneratedColumn<String>('clinic_or_hospital_name', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _doctorNameMeta =
      const VerificationMeta('doctorName');
  @override
  late final GeneratedColumn<String> doctorName = GeneratedColumn<String>(
      'doctor_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _issueDateMeta =
      const VerificationMeta('issueDate');
  @override
  late final GeneratedColumn<DateTime> issueDate = GeneratedColumn<DateTime>(
      'issue_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _expiryDateMeta =
      const VerificationMeta('expiryDate');
  @override
  late final GeneratedColumn<DateTime> expiryDate = GeneratedColumn<DateTime>(
      'expiry_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _rawSmsContentMeta =
      const VerificationMeta('rawSmsContent');
  @override
  late final GeneratedColumn<String> rawSmsContent = GeneratedColumn<String>(
      'raw_sms_content', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _processingStatusMeta =
      const VerificationMeta('processingStatus');
  @override
  late final GeneratedColumn<String> processingStatus = GeneratedColumn<String>(
      'processing_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('RAW_PARSED'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        prescriptionNumber,
        otpCode,
        nationalIdHash,
        clinicOrHospitalName,
        doctorName,
        issueDate,
        expiryDate,
        rawSmsContent,
        processingStatus,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wasfaty_prescriptions';
  @override
  VerificationContext validateIntegrity(
      Insertable<WasfatyPrescriptionData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('prescription_number')) {
      context.handle(
          _prescriptionNumberMeta,
          prescriptionNumber.isAcceptableOrUnknown(
              data['prescription_number']!, _prescriptionNumberMeta));
    } else if (isInserting) {
      context.missing(_prescriptionNumberMeta);
    }
    if (data.containsKey('otp_code')) {
      context.handle(_otpCodeMeta,
          otpCode.isAcceptableOrUnknown(data['otp_code']!, _otpCodeMeta));
    }
    if (data.containsKey('national_id_hash')) {
      context.handle(
          _nationalIdHashMeta,
          nationalIdHash.isAcceptableOrUnknown(
              data['national_id_hash']!, _nationalIdHashMeta));
    }
    if (data.containsKey('clinic_or_hospital_name')) {
      context.handle(
          _clinicOrHospitalNameMeta,
          clinicOrHospitalName.isAcceptableOrUnknown(
              data['clinic_or_hospital_name']!, _clinicOrHospitalNameMeta));
    }
    if (data.containsKey('doctor_name')) {
      context.handle(
          _doctorNameMeta,
          doctorName.isAcceptableOrUnknown(
              data['doctor_name']!, _doctorNameMeta));
    }
    if (data.containsKey('issue_date')) {
      context.handle(_issueDateMeta,
          issueDate.isAcceptableOrUnknown(data['issue_date']!, _issueDateMeta));
    }
    if (data.containsKey('expiry_date')) {
      context.handle(
          _expiryDateMeta,
          expiryDate.isAcceptableOrUnknown(
              data['expiry_date']!, _expiryDateMeta));
    }
    if (data.containsKey('raw_sms_content')) {
      context.handle(
          _rawSmsContentMeta,
          rawSmsContent.isAcceptableOrUnknown(
              data['raw_sms_content']!, _rawSmsContentMeta));
    } else if (isInserting) {
      context.missing(_rawSmsContentMeta);
    }
    if (data.containsKey('processing_status')) {
      context.handle(
          _processingStatusMeta,
          processingStatus.isAcceptableOrUnknown(
              data['processing_status']!, _processingStatusMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WasfatyPrescriptionData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WasfatyPrescriptionData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      prescriptionNumber: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}prescription_number'])!,
      otpCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}otp_code']),
      nationalIdHash: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}national_id_hash']),
      clinicOrHospitalName: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}clinic_or_hospital_name']),
      doctorName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}doctor_name']),
      issueDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}issue_date']),
      expiryDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}expiry_date']),
      rawSmsContent: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}raw_sms_content'])!,
      processingStatus: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}processing_status'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $WasfatyPrescriptionsTable createAlias(String alias) {
    return $WasfatyPrescriptionsTable(attachedDatabase, alias);
  }
}

class WasfatyPrescriptionData extends DataClass
    implements Insertable<WasfatyPrescriptionData> {
  final int id;
  final String prescriptionNumber;
  final String? otpCode;
  final String? nationalIdHash;
  final String? clinicOrHospitalName;
  final String? doctorName;
  final DateTime? issueDate;
  final DateTime? expiryDate;
  final String rawSmsContent;
  final String processingStatus;
  final DateTime createdAt;
  const WasfatyPrescriptionData(
      {required this.id,
      required this.prescriptionNumber,
      this.otpCode,
      this.nationalIdHash,
      this.clinicOrHospitalName,
      this.doctorName,
      this.issueDate,
      this.expiryDate,
      required this.rawSmsContent,
      required this.processingStatus,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['prescription_number'] = Variable<String>(prescriptionNumber);
    if (!nullToAbsent || otpCode != null) {
      map['otp_code'] = Variable<String>(otpCode);
    }
    if (!nullToAbsent || nationalIdHash != null) {
      map['national_id_hash'] = Variable<String>(nationalIdHash);
    }
    if (!nullToAbsent || clinicOrHospitalName != null) {
      map['clinic_or_hospital_name'] = Variable<String>(clinicOrHospitalName);
    }
    if (!nullToAbsent || doctorName != null) {
      map['doctor_name'] = Variable<String>(doctorName);
    }
    if (!nullToAbsent || issueDate != null) {
      map['issue_date'] = Variable<DateTime>(issueDate);
    }
    if (!nullToAbsent || expiryDate != null) {
      map['expiry_date'] = Variable<DateTime>(expiryDate);
    }
    map['raw_sms_content'] = Variable<String>(rawSmsContent);
    map['processing_status'] = Variable<String>(processingStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  WasfatyPrescriptionsCompanion toCompanion(bool nullToAbsent) {
    return WasfatyPrescriptionsCompanion(
      id: Value(id),
      prescriptionNumber: Value(prescriptionNumber),
      otpCode: otpCode == null && nullToAbsent
          ? const Value.absent()
          : Value(otpCode),
      nationalIdHash: nationalIdHash == null && nullToAbsent
          ? const Value.absent()
          : Value(nationalIdHash),
      clinicOrHospitalName: clinicOrHospitalName == null && nullToAbsent
          ? const Value.absent()
          : Value(clinicOrHospitalName),
      doctorName: doctorName == null && nullToAbsent
          ? const Value.absent()
          : Value(doctorName),
      issueDate: issueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(issueDate),
      expiryDate: expiryDate == null && nullToAbsent
          ? const Value.absent()
          : Value(expiryDate),
      rawSmsContent: Value(rawSmsContent),
      processingStatus: Value(processingStatus),
      createdAt: Value(createdAt),
    );
  }

  factory WasfatyPrescriptionData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WasfatyPrescriptionData(
      id: serializer.fromJson<int>(json['id']),
      prescriptionNumber:
          serializer.fromJson<String>(json['prescriptionNumber']),
      otpCode: serializer.fromJson<String?>(json['otpCode']),
      nationalIdHash: serializer.fromJson<String?>(json['nationalIdHash']),
      clinicOrHospitalName:
          serializer.fromJson<String?>(json['clinicOrHospitalName']),
      doctorName: serializer.fromJson<String?>(json['doctorName']),
      issueDate: serializer.fromJson<DateTime?>(json['issueDate']),
      expiryDate: serializer.fromJson<DateTime?>(json['expiryDate']),
      rawSmsContent: serializer.fromJson<String>(json['rawSmsContent']),
      processingStatus: serializer.fromJson<String>(json['processingStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'prescriptionNumber': serializer.toJson<String>(prescriptionNumber),
      'otpCode': serializer.toJson<String?>(otpCode),
      'nationalIdHash': serializer.toJson<String?>(nationalIdHash),
      'clinicOrHospitalName': serializer.toJson<String?>(clinicOrHospitalName),
      'doctorName': serializer.toJson<String?>(doctorName),
      'issueDate': serializer.toJson<DateTime?>(issueDate),
      'expiryDate': serializer.toJson<DateTime?>(expiryDate),
      'rawSmsContent': serializer.toJson<String>(rawSmsContent),
      'processingStatus': serializer.toJson<String>(processingStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  WasfatyPrescriptionData copyWith(
          {int? id,
          String? prescriptionNumber,
          Value<String?> otpCode = const Value.absent(),
          Value<String?> nationalIdHash = const Value.absent(),
          Value<String?> clinicOrHospitalName = const Value.absent(),
          Value<String?> doctorName = const Value.absent(),
          Value<DateTime?> issueDate = const Value.absent(),
          Value<DateTime?> expiryDate = const Value.absent(),
          String? rawSmsContent,
          String? processingStatus,
          DateTime? createdAt}) =>
      WasfatyPrescriptionData(
        id: id ?? this.id,
        prescriptionNumber: prescriptionNumber ?? this.prescriptionNumber,
        otpCode: otpCode.present ? otpCode.value : this.otpCode,
        nationalIdHash:
            nationalIdHash.present ? nationalIdHash.value : this.nationalIdHash,
        clinicOrHospitalName: clinicOrHospitalName.present
            ? clinicOrHospitalName.value
            : this.clinicOrHospitalName,
        doctorName: doctorName.present ? doctorName.value : this.doctorName,
        issueDate: issueDate.present ? issueDate.value : this.issueDate,
        expiryDate: expiryDate.present ? expiryDate.value : this.expiryDate,
        rawSmsContent: rawSmsContent ?? this.rawSmsContent,
        processingStatus: processingStatus ?? this.processingStatus,
        createdAt: createdAt ?? this.createdAt,
      );
  WasfatyPrescriptionData copyWithCompanion(
      WasfatyPrescriptionsCompanion data) {
    return WasfatyPrescriptionData(
      id: data.id.present ? data.id.value : this.id,
      prescriptionNumber: data.prescriptionNumber.present
          ? data.prescriptionNumber.value
          : this.prescriptionNumber,
      otpCode: data.otpCode.present ? data.otpCode.value : this.otpCode,
      nationalIdHash: data.nationalIdHash.present
          ? data.nationalIdHash.value
          : this.nationalIdHash,
      clinicOrHospitalName: data.clinicOrHospitalName.present
          ? data.clinicOrHospitalName.value
          : this.clinicOrHospitalName,
      doctorName:
          data.doctorName.present ? data.doctorName.value : this.doctorName,
      issueDate: data.issueDate.present ? data.issueDate.value : this.issueDate,
      expiryDate:
          data.expiryDate.present ? data.expiryDate.value : this.expiryDate,
      rawSmsContent: data.rawSmsContent.present
          ? data.rawSmsContent.value
          : this.rawSmsContent,
      processingStatus: data.processingStatus.present
          ? data.processingStatus.value
          : this.processingStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WasfatyPrescriptionData(')
          ..write('id: $id, ')
          ..write('prescriptionNumber: $prescriptionNumber, ')
          ..write('otpCode: $otpCode, ')
          ..write('nationalIdHash: $nationalIdHash, ')
          ..write('clinicOrHospitalName: $clinicOrHospitalName, ')
          ..write('doctorName: $doctorName, ')
          ..write('issueDate: $issueDate, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('rawSmsContent: $rawSmsContent, ')
          ..write('processingStatus: $processingStatus, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      prescriptionNumber,
      otpCode,
      nationalIdHash,
      clinicOrHospitalName,
      doctorName,
      issueDate,
      expiryDate,
      rawSmsContent,
      processingStatus,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WasfatyPrescriptionData &&
          other.id == this.id &&
          other.prescriptionNumber == this.prescriptionNumber &&
          other.otpCode == this.otpCode &&
          other.nationalIdHash == this.nationalIdHash &&
          other.clinicOrHospitalName == this.clinicOrHospitalName &&
          other.doctorName == this.doctorName &&
          other.issueDate == this.issueDate &&
          other.expiryDate == this.expiryDate &&
          other.rawSmsContent == this.rawSmsContent &&
          other.processingStatus == this.processingStatus &&
          other.createdAt == this.createdAt);
}

class WasfatyPrescriptionsCompanion
    extends UpdateCompanion<WasfatyPrescriptionData> {
  final Value<int> id;
  final Value<String> prescriptionNumber;
  final Value<String?> otpCode;
  final Value<String?> nationalIdHash;
  final Value<String?> clinicOrHospitalName;
  final Value<String?> doctorName;
  final Value<DateTime?> issueDate;
  final Value<DateTime?> expiryDate;
  final Value<String> rawSmsContent;
  final Value<String> processingStatus;
  final Value<DateTime> createdAt;
  const WasfatyPrescriptionsCompanion({
    this.id = const Value.absent(),
    this.prescriptionNumber = const Value.absent(),
    this.otpCode = const Value.absent(),
    this.nationalIdHash = const Value.absent(),
    this.clinicOrHospitalName = const Value.absent(),
    this.doctorName = const Value.absent(),
    this.issueDate = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.rawSmsContent = const Value.absent(),
    this.processingStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  WasfatyPrescriptionsCompanion.insert({
    this.id = const Value.absent(),
    required String prescriptionNumber,
    this.otpCode = const Value.absent(),
    this.nationalIdHash = const Value.absent(),
    this.clinicOrHospitalName = const Value.absent(),
    this.doctorName = const Value.absent(),
    this.issueDate = const Value.absent(),
    this.expiryDate = const Value.absent(),
    required String rawSmsContent,
    this.processingStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : prescriptionNumber = Value(prescriptionNumber),
        rawSmsContent = Value(rawSmsContent);
  static Insertable<WasfatyPrescriptionData> custom({
    Expression<int>? id,
    Expression<String>? prescriptionNumber,
    Expression<String>? otpCode,
    Expression<String>? nationalIdHash,
    Expression<String>? clinicOrHospitalName,
    Expression<String>? doctorName,
    Expression<DateTime>? issueDate,
    Expression<DateTime>? expiryDate,
    Expression<String>? rawSmsContent,
    Expression<String>? processingStatus,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (prescriptionNumber != null) 'prescription_number': prescriptionNumber,
      if (otpCode != null) 'otp_code': otpCode,
      if (nationalIdHash != null) 'national_id_hash': nationalIdHash,
      if (clinicOrHospitalName != null)
        'clinic_or_hospital_name': clinicOrHospitalName,
      if (doctorName != null) 'doctor_name': doctorName,
      if (issueDate != null) 'issue_date': issueDate,
      if (expiryDate != null) 'expiry_date': expiryDate,
      if (rawSmsContent != null) 'raw_sms_content': rawSmsContent,
      if (processingStatus != null) 'processing_status': processingStatus,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  WasfatyPrescriptionsCompanion copyWith(
      {Value<int>? id,
      Value<String>? prescriptionNumber,
      Value<String?>? otpCode,
      Value<String?>? nationalIdHash,
      Value<String?>? clinicOrHospitalName,
      Value<String?>? doctorName,
      Value<DateTime?>? issueDate,
      Value<DateTime?>? expiryDate,
      Value<String>? rawSmsContent,
      Value<String>? processingStatus,
      Value<DateTime>? createdAt}) {
    return WasfatyPrescriptionsCompanion(
      id: id ?? this.id,
      prescriptionNumber: prescriptionNumber ?? this.prescriptionNumber,
      otpCode: otpCode ?? this.otpCode,
      nationalIdHash: nationalIdHash ?? this.nationalIdHash,
      clinicOrHospitalName: clinicOrHospitalName ?? this.clinicOrHospitalName,
      doctorName: doctorName ?? this.doctorName,
      issueDate: issueDate ?? this.issueDate,
      expiryDate: expiryDate ?? this.expiryDate,
      rawSmsContent: rawSmsContent ?? this.rawSmsContent,
      processingStatus: processingStatus ?? this.processingStatus,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (prescriptionNumber.present) {
      map['prescription_number'] = Variable<String>(prescriptionNumber.value);
    }
    if (otpCode.present) {
      map['otp_code'] = Variable<String>(otpCode.value);
    }
    if (nationalIdHash.present) {
      map['national_id_hash'] = Variable<String>(nationalIdHash.value);
    }
    if (clinicOrHospitalName.present) {
      map['clinic_or_hospital_name'] =
          Variable<String>(clinicOrHospitalName.value);
    }
    if (doctorName.present) {
      map['doctor_name'] = Variable<String>(doctorName.value);
    }
    if (issueDate.present) {
      map['issue_date'] = Variable<DateTime>(issueDate.value);
    }
    if (expiryDate.present) {
      map['expiry_date'] = Variable<DateTime>(expiryDate.value);
    }
    if (rawSmsContent.present) {
      map['raw_sms_content'] = Variable<String>(rawSmsContent.value);
    }
    if (processingStatus.present) {
      map['processing_status'] = Variable<String>(processingStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WasfatyPrescriptionsCompanion(')
          ..write('id: $id, ')
          ..write('prescriptionNumber: $prescriptionNumber, ')
          ..write('otpCode: $otpCode, ')
          ..write('nationalIdHash: $nationalIdHash, ')
          ..write('clinicOrHospitalName: $clinicOrHospitalName, ')
          ..write('doctorName: $doctorName, ')
          ..write('issueDate: $issueDate, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('rawSmsContent: $rawSmsContent, ')
          ..write('processingStatus: $processingStatus, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $PrescribedItemsTable extends PrescribedItems
    with TableInfo<$PrescribedItemsTable, PrescribedItemData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrescribedItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _prescriptionIdMeta =
      const VerificationMeta('prescriptionId');
  @override
  late final GeneratedColumn<int> prescriptionId = GeneratedColumn<int>(
      'prescription_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES wasfaty_prescriptions (id) ON DELETE CASCADE'));
  static const VerificationMeta _rawDrugTextMeta =
      const VerificationMeta('rawDrugText');
  @override
  late final GeneratedColumn<String> rawDrugText = GeneratedColumn<String>(
      'raw_drug_text', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _matchedMedicationIdMeta =
      const VerificationMeta('matchedMedicationId');
  @override
  late final GeneratedColumn<int> matchedMedicationId = GeneratedColumn<int>(
      'matched_medication_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES medications (id) ON DELETE SET NULL'));
  static const VerificationMeta _prescribedQuantityMeta =
      const VerificationMeta('prescribedQuantity');
  @override
  late final GeneratedColumn<int> prescribedQuantity = GeneratedColumn<int>(
      'prescribed_quantity', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _durationInDaysMeta =
      const VerificationMeta('durationInDays');
  @override
  late final GeneratedColumn<int> durationInDays = GeneratedColumn<int>(
      'duration_in_days', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _dosageInstructionsMeta =
      const VerificationMeta('dosageInstructions');
  @override
  late final GeneratedColumn<String> dosageInstructions =
      GeneratedColumn<String>('dosage_instructions', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        prescriptionId,
        rawDrugText,
        matchedMedicationId,
        prescribedQuantity,
        durationInDays,
        dosageInstructions
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prescribed_items';
  @override
  VerificationContext validateIntegrity(Insertable<PrescribedItemData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('prescription_id')) {
      context.handle(
          _prescriptionIdMeta,
          prescriptionId.isAcceptableOrUnknown(
              data['prescription_id']!, _prescriptionIdMeta));
    } else if (isInserting) {
      context.missing(_prescriptionIdMeta);
    }
    if (data.containsKey('raw_drug_text')) {
      context.handle(
          _rawDrugTextMeta,
          rawDrugText.isAcceptableOrUnknown(
              data['raw_drug_text']!, _rawDrugTextMeta));
    } else if (isInserting) {
      context.missing(_rawDrugTextMeta);
    }
    if (data.containsKey('matched_medication_id')) {
      context.handle(
          _matchedMedicationIdMeta,
          matchedMedicationId.isAcceptableOrUnknown(
              data['matched_medication_id']!, _matchedMedicationIdMeta));
    }
    if (data.containsKey('prescribed_quantity')) {
      context.handle(
          _prescribedQuantityMeta,
          prescribedQuantity.isAcceptableOrUnknown(
              data['prescribed_quantity']!, _prescribedQuantityMeta));
    }
    if (data.containsKey('duration_in_days')) {
      context.handle(
          _durationInDaysMeta,
          durationInDays.isAcceptableOrUnknown(
              data['duration_in_days']!, _durationInDaysMeta));
    }
    if (data.containsKey('dosage_instructions')) {
      context.handle(
          _dosageInstructionsMeta,
          dosageInstructions.isAcceptableOrUnknown(
              data['dosage_instructions']!, _dosageInstructionsMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PrescribedItemData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PrescribedItemData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      prescriptionId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}prescription_id'])!,
      rawDrugText: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}raw_drug_text'])!,
      matchedMedicationId: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}matched_medication_id']),
      prescribedQuantity: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}prescribed_quantity'])!,
      durationInDays: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_in_days']),
      dosageInstructions: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}dosage_instructions']),
    );
  }

  @override
  $PrescribedItemsTable createAlias(String alias) {
    return $PrescribedItemsTable(attachedDatabase, alias);
  }
}

class PrescribedItemData extends DataClass
    implements Insertable<PrescribedItemData> {
  final int id;
  final int prescriptionId;
  final String rawDrugText;
  final int? matchedMedicationId;
  final int prescribedQuantity;
  final int? durationInDays;
  final String? dosageInstructions;
  const PrescribedItemData(
      {required this.id,
      required this.prescriptionId,
      required this.rawDrugText,
      this.matchedMedicationId,
      required this.prescribedQuantity,
      this.durationInDays,
      this.dosageInstructions});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['prescription_id'] = Variable<int>(prescriptionId);
    map['raw_drug_text'] = Variable<String>(rawDrugText);
    if (!nullToAbsent || matchedMedicationId != null) {
      map['matched_medication_id'] = Variable<int>(matchedMedicationId);
    }
    map['prescribed_quantity'] = Variable<int>(prescribedQuantity);
    if (!nullToAbsent || durationInDays != null) {
      map['duration_in_days'] = Variable<int>(durationInDays);
    }
    if (!nullToAbsent || dosageInstructions != null) {
      map['dosage_instructions'] = Variable<String>(dosageInstructions);
    }
    return map;
  }

  PrescribedItemsCompanion toCompanion(bool nullToAbsent) {
    return PrescribedItemsCompanion(
      id: Value(id),
      prescriptionId: Value(prescriptionId),
      rawDrugText: Value(rawDrugText),
      matchedMedicationId: matchedMedicationId == null && nullToAbsent
          ? const Value.absent()
          : Value(matchedMedicationId),
      prescribedQuantity: Value(prescribedQuantity),
      durationInDays: durationInDays == null && nullToAbsent
          ? const Value.absent()
          : Value(durationInDays),
      dosageInstructions: dosageInstructions == null && nullToAbsent
          ? const Value.absent()
          : Value(dosageInstructions),
    );
  }

  factory PrescribedItemData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PrescribedItemData(
      id: serializer.fromJson<int>(json['id']),
      prescriptionId: serializer.fromJson<int>(json['prescriptionId']),
      rawDrugText: serializer.fromJson<String>(json['rawDrugText']),
      matchedMedicationId:
          serializer.fromJson<int?>(json['matchedMedicationId']),
      prescribedQuantity: serializer.fromJson<int>(json['prescribedQuantity']),
      durationInDays: serializer.fromJson<int?>(json['durationInDays']),
      dosageInstructions:
          serializer.fromJson<String?>(json['dosageInstructions']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'prescriptionId': serializer.toJson<int>(prescriptionId),
      'rawDrugText': serializer.toJson<String>(rawDrugText),
      'matchedMedicationId': serializer.toJson<int?>(matchedMedicationId),
      'prescribedQuantity': serializer.toJson<int>(prescribedQuantity),
      'durationInDays': serializer.toJson<int?>(durationInDays),
      'dosageInstructions': serializer.toJson<String?>(dosageInstructions),
    };
  }

  PrescribedItemData copyWith(
          {int? id,
          int? prescriptionId,
          String? rawDrugText,
          Value<int?> matchedMedicationId = const Value.absent(),
          int? prescribedQuantity,
          Value<int?> durationInDays = const Value.absent(),
          Value<String?> dosageInstructions = const Value.absent()}) =>
      PrescribedItemData(
        id: id ?? this.id,
        prescriptionId: prescriptionId ?? this.prescriptionId,
        rawDrugText: rawDrugText ?? this.rawDrugText,
        matchedMedicationId: matchedMedicationId.present
            ? matchedMedicationId.value
            : this.matchedMedicationId,
        prescribedQuantity: prescribedQuantity ?? this.prescribedQuantity,
        durationInDays:
            durationInDays.present ? durationInDays.value : this.durationInDays,
        dosageInstructions: dosageInstructions.present
            ? dosageInstructions.value
            : this.dosageInstructions,
      );
  PrescribedItemData copyWithCompanion(PrescribedItemsCompanion data) {
    return PrescribedItemData(
      id: data.id.present ? data.id.value : this.id,
      prescriptionId: data.prescriptionId.present
          ? data.prescriptionId.value
          : this.prescriptionId,
      rawDrugText:
          data.rawDrugText.present ? data.rawDrugText.value : this.rawDrugText,
      matchedMedicationId: data.matchedMedicationId.present
          ? data.matchedMedicationId.value
          : this.matchedMedicationId,
      prescribedQuantity: data.prescribedQuantity.present
          ? data.prescribedQuantity.value
          : this.prescribedQuantity,
      durationInDays: data.durationInDays.present
          ? data.durationInDays.value
          : this.durationInDays,
      dosageInstructions: data.dosageInstructions.present
          ? data.dosageInstructions.value
          : this.dosageInstructions,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PrescribedItemData(')
          ..write('id: $id, ')
          ..write('prescriptionId: $prescriptionId, ')
          ..write('rawDrugText: $rawDrugText, ')
          ..write('matchedMedicationId: $matchedMedicationId, ')
          ..write('prescribedQuantity: $prescribedQuantity, ')
          ..write('durationInDays: $durationInDays, ')
          ..write('dosageInstructions: $dosageInstructions')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      prescriptionId,
      rawDrugText,
      matchedMedicationId,
      prescribedQuantity,
      durationInDays,
      dosageInstructions);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PrescribedItemData &&
          other.id == this.id &&
          other.prescriptionId == this.prescriptionId &&
          other.rawDrugText == this.rawDrugText &&
          other.matchedMedicationId == this.matchedMedicationId &&
          other.prescribedQuantity == this.prescribedQuantity &&
          other.durationInDays == this.durationInDays &&
          other.dosageInstructions == this.dosageInstructions);
}

class PrescribedItemsCompanion extends UpdateCompanion<PrescribedItemData> {
  final Value<int> id;
  final Value<int> prescriptionId;
  final Value<String> rawDrugText;
  final Value<int?> matchedMedicationId;
  final Value<int> prescribedQuantity;
  final Value<int?> durationInDays;
  final Value<String?> dosageInstructions;
  const PrescribedItemsCompanion({
    this.id = const Value.absent(),
    this.prescriptionId = const Value.absent(),
    this.rawDrugText = const Value.absent(),
    this.matchedMedicationId = const Value.absent(),
    this.prescribedQuantity = const Value.absent(),
    this.durationInDays = const Value.absent(),
    this.dosageInstructions = const Value.absent(),
  });
  PrescribedItemsCompanion.insert({
    this.id = const Value.absent(),
    required int prescriptionId,
    required String rawDrugText,
    this.matchedMedicationId = const Value.absent(),
    this.prescribedQuantity = const Value.absent(),
    this.durationInDays = const Value.absent(),
    this.dosageInstructions = const Value.absent(),
  })  : prescriptionId = Value(prescriptionId),
        rawDrugText = Value(rawDrugText);
  static Insertable<PrescribedItemData> custom({
    Expression<int>? id,
    Expression<int>? prescriptionId,
    Expression<String>? rawDrugText,
    Expression<int>? matchedMedicationId,
    Expression<int>? prescribedQuantity,
    Expression<int>? durationInDays,
    Expression<String>? dosageInstructions,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (prescriptionId != null) 'prescription_id': prescriptionId,
      if (rawDrugText != null) 'raw_drug_text': rawDrugText,
      if (matchedMedicationId != null)
        'matched_medication_id': matchedMedicationId,
      if (prescribedQuantity != null) 'prescribed_quantity': prescribedQuantity,
      if (durationInDays != null) 'duration_in_days': durationInDays,
      if (dosageInstructions != null) 'dosage_instructions': dosageInstructions,
    });
  }

  PrescribedItemsCompanion copyWith(
      {Value<int>? id,
      Value<int>? prescriptionId,
      Value<String>? rawDrugText,
      Value<int?>? matchedMedicationId,
      Value<int>? prescribedQuantity,
      Value<int?>? durationInDays,
      Value<String?>? dosageInstructions}) {
    return PrescribedItemsCompanion(
      id: id ?? this.id,
      prescriptionId: prescriptionId ?? this.prescriptionId,
      rawDrugText: rawDrugText ?? this.rawDrugText,
      matchedMedicationId: matchedMedicationId ?? this.matchedMedicationId,
      prescribedQuantity: prescribedQuantity ?? this.prescribedQuantity,
      durationInDays: durationInDays ?? this.durationInDays,
      dosageInstructions: dosageInstructions ?? this.dosageInstructions,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (prescriptionId.present) {
      map['prescription_id'] = Variable<int>(prescriptionId.value);
    }
    if (rawDrugText.present) {
      map['raw_drug_text'] = Variable<String>(rawDrugText.value);
    }
    if (matchedMedicationId.present) {
      map['matched_medication_id'] = Variable<int>(matchedMedicationId.value);
    }
    if (prescribedQuantity.present) {
      map['prescribed_quantity'] = Variable<int>(prescribedQuantity.value);
    }
    if (durationInDays.present) {
      map['duration_in_days'] = Variable<int>(durationInDays.value);
    }
    if (dosageInstructions.present) {
      map['dosage_instructions'] = Variable<String>(dosageInstructions.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrescribedItemsCompanion(')
          ..write('id: $id, ')
          ..write('prescriptionId: $prescriptionId, ')
          ..write('rawDrugText: $rawDrugText, ')
          ..write('matchedMedicationId: $matchedMedicationId, ')
          ..write('prescribedQuantity: $prescribedQuantity, ')
          ..write('durationInDays: $durationInDays, ')
          ..write('dosageInstructions: $dosageInstructions')
          ..write(')'))
        .toString();
  }
}

class $PharmacyOrdersTable extends PharmacyOrders
    with TableInfo<$PharmacyOrdersTable, PharmacyOrderData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PharmacyOrdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _prescriptionIdMeta =
      const VerificationMeta('prescriptionId');
  @override
  late final GeneratedColumn<int> prescriptionId = GeneratedColumn<int>(
      'prescription_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES wasfaty_prescriptions (id) ON DELETE RESTRICT'));
  static const VerificationMeta _pharmacyProviderMeta =
      const VerificationMeta('pharmacyProvider');
  @override
  late final GeneratedColumn<String> pharmacyProvider = GeneratedColumn<String>(
      'pharmacy_provider', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _orderReferenceNumberMeta =
      const VerificationMeta('orderReferenceNumber');
  @override
  late final GeneratedColumn<String> orderReferenceNumber =
      GeneratedColumn<String>('order_reference_number', aliasedName, true,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _orderStatusMeta =
      const VerificationMeta('orderStatus');
  @override
  late final GeneratedColumn<String> orderStatus = GeneratedColumn<String>(
      'order_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('DRAFT'));
  static const VerificationMeta _deliveryLatitudeMeta =
      const VerificationMeta('deliveryLatitude');
  @override
  late final GeneratedColumn<double> deliveryLatitude = GeneratedColumn<double>(
      'delivery_latitude', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _deliveryLongitudeMeta =
      const VerificationMeta('deliveryLongitude');
  @override
  late final GeneratedColumn<double> deliveryLongitude =
      GeneratedColumn<double>('delivery_longitude', aliasedName, true,
          type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _deliveryAddressTextMeta =
      const VerificationMeta('deliveryAddressText');
  @override
  late final GeneratedColumn<String> deliveryAddressText =
      GeneratedColumn<String>('delivery_address_text', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _estimatedDeliveryTimeMeta =
      const VerificationMeta('estimatedDeliveryTime');
  @override
  late final GeneratedColumn<DateTime> estimatedDeliveryTime =
      GeneratedColumn<DateTime>('estimated_delivery_time', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _trackingUrlMeta =
      const VerificationMeta('trackingUrl');
  @override
  late final GeneratedColumn<String> trackingUrl = GeneratedColumn<String>(
      'tracking_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _totalDeliveryFeeMeta =
      const VerificationMeta('totalDeliveryFee');
  @override
  late final GeneratedColumn<double> totalDeliveryFee = GeneratedColumn<double>(
      'total_delivery_fee', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        prescriptionId,
        pharmacyProvider,
        orderReferenceNumber,
        orderStatus,
        deliveryLatitude,
        deliveryLongitude,
        deliveryAddressText,
        estimatedDeliveryTime,
        trackingUrl,
        totalDeliveryFee,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pharmacy_orders';
  @override
  VerificationContext validateIntegrity(Insertable<PharmacyOrderData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('prescription_id')) {
      context.handle(
          _prescriptionIdMeta,
          prescriptionId.isAcceptableOrUnknown(
              data['prescription_id']!, _prescriptionIdMeta));
    } else if (isInserting) {
      context.missing(_prescriptionIdMeta);
    }
    if (data.containsKey('pharmacy_provider')) {
      context.handle(
          _pharmacyProviderMeta,
          pharmacyProvider.isAcceptableOrUnknown(
              data['pharmacy_provider']!, _pharmacyProviderMeta));
    } else if (isInserting) {
      context.missing(_pharmacyProviderMeta);
    }
    if (data.containsKey('order_reference_number')) {
      context.handle(
          _orderReferenceNumberMeta,
          orderReferenceNumber.isAcceptableOrUnknown(
              data['order_reference_number']!, _orderReferenceNumberMeta));
    }
    if (data.containsKey('order_status')) {
      context.handle(
          _orderStatusMeta,
          orderStatus.isAcceptableOrUnknown(
              data['order_status']!, _orderStatusMeta));
    }
    if (data.containsKey('delivery_latitude')) {
      context.handle(
          _deliveryLatitudeMeta,
          deliveryLatitude.isAcceptableOrUnknown(
              data['delivery_latitude']!, _deliveryLatitudeMeta));
    }
    if (data.containsKey('delivery_longitude')) {
      context.handle(
          _deliveryLongitudeMeta,
          deliveryLongitude.isAcceptableOrUnknown(
              data['delivery_longitude']!, _deliveryLongitudeMeta));
    }
    if (data.containsKey('delivery_address_text')) {
      context.handle(
          _deliveryAddressTextMeta,
          deliveryAddressText.isAcceptableOrUnknown(
              data['delivery_address_text']!, _deliveryAddressTextMeta));
    }
    if (data.containsKey('estimated_delivery_time')) {
      context.handle(
          _estimatedDeliveryTimeMeta,
          estimatedDeliveryTime.isAcceptableOrUnknown(
              data['estimated_delivery_time']!, _estimatedDeliveryTimeMeta));
    }
    if (data.containsKey('tracking_url')) {
      context.handle(
          _trackingUrlMeta,
          trackingUrl.isAcceptableOrUnknown(
              data['tracking_url']!, _trackingUrlMeta));
    }
    if (data.containsKey('total_delivery_fee')) {
      context.handle(
          _totalDeliveryFeeMeta,
          totalDeliveryFee.isAcceptableOrUnknown(
              data['total_delivery_fee']!, _totalDeliveryFeeMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PharmacyOrderData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PharmacyOrderData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      prescriptionId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}prescription_id'])!,
      pharmacyProvider: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}pharmacy_provider'])!,
      orderReferenceNumber: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}order_reference_number']),
      orderStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}order_status'])!,
      deliveryLatitude: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}delivery_latitude']),
      deliveryLongitude: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}delivery_longitude']),
      deliveryAddressText: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}delivery_address_text']),
      estimatedDeliveryTime: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime,
          data['${effectivePrefix}estimated_delivery_time']),
      trackingUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tracking_url']),
      totalDeliveryFee: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}total_delivery_fee'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $PharmacyOrdersTable createAlias(String alias) {
    return $PharmacyOrdersTable(attachedDatabase, alias);
  }
}

class PharmacyOrderData extends DataClass
    implements Insertable<PharmacyOrderData> {
  final int id;
  final int prescriptionId;
  final String pharmacyProvider;
  final String? orderReferenceNumber;
  final String orderStatus;
  final double? deliveryLatitude;
  final double? deliveryLongitude;
  final String? deliveryAddressText;
  final DateTime? estimatedDeliveryTime;
  final String? trackingUrl;
  final double totalDeliveryFee;
  final DateTime createdAt;
  final DateTime updatedAt;
  const PharmacyOrderData(
      {required this.id,
      required this.prescriptionId,
      required this.pharmacyProvider,
      this.orderReferenceNumber,
      required this.orderStatus,
      this.deliveryLatitude,
      this.deliveryLongitude,
      this.deliveryAddressText,
      this.estimatedDeliveryTime,
      this.trackingUrl,
      required this.totalDeliveryFee,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['prescription_id'] = Variable<int>(prescriptionId);
    map['pharmacy_provider'] = Variable<String>(pharmacyProvider);
    if (!nullToAbsent || orderReferenceNumber != null) {
      map['order_reference_number'] = Variable<String>(orderReferenceNumber);
    }
    map['order_status'] = Variable<String>(orderStatus);
    if (!nullToAbsent || deliveryLatitude != null) {
      map['delivery_latitude'] = Variable<double>(deliveryLatitude);
    }
    if (!nullToAbsent || deliveryLongitude != null) {
      map['delivery_longitude'] = Variable<double>(deliveryLongitude);
    }
    if (!nullToAbsent || deliveryAddressText != null) {
      map['delivery_address_text'] = Variable<String>(deliveryAddressText);
    }
    if (!nullToAbsent || estimatedDeliveryTime != null) {
      map['estimated_delivery_time'] =
          Variable<DateTime>(estimatedDeliveryTime);
    }
    if (!nullToAbsent || trackingUrl != null) {
      map['tracking_url'] = Variable<String>(trackingUrl);
    }
    map['total_delivery_fee'] = Variable<double>(totalDeliveryFee);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PharmacyOrdersCompanion toCompanion(bool nullToAbsent) {
    return PharmacyOrdersCompanion(
      id: Value(id),
      prescriptionId: Value(prescriptionId),
      pharmacyProvider: Value(pharmacyProvider),
      orderReferenceNumber: orderReferenceNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(orderReferenceNumber),
      orderStatus: Value(orderStatus),
      deliveryLatitude: deliveryLatitude == null && nullToAbsent
          ? const Value.absent()
          : Value(deliveryLatitude),
      deliveryLongitude: deliveryLongitude == null && nullToAbsent
          ? const Value.absent()
          : Value(deliveryLongitude),
      deliveryAddressText: deliveryAddressText == null && nullToAbsent
          ? const Value.absent()
          : Value(deliveryAddressText),
      estimatedDeliveryTime: estimatedDeliveryTime == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedDeliveryTime),
      trackingUrl: trackingUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(trackingUrl),
      totalDeliveryFee: Value(totalDeliveryFee),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PharmacyOrderData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PharmacyOrderData(
      id: serializer.fromJson<int>(json['id']),
      prescriptionId: serializer.fromJson<int>(json['prescriptionId']),
      pharmacyProvider: serializer.fromJson<String>(json['pharmacyProvider']),
      orderReferenceNumber:
          serializer.fromJson<String?>(json['orderReferenceNumber']),
      orderStatus: serializer.fromJson<String>(json['orderStatus']),
      deliveryLatitude: serializer.fromJson<double?>(json['deliveryLatitude']),
      deliveryLongitude:
          serializer.fromJson<double?>(json['deliveryLongitude']),
      deliveryAddressText:
          serializer.fromJson<String?>(json['deliveryAddressText']),
      estimatedDeliveryTime:
          serializer.fromJson<DateTime?>(json['estimatedDeliveryTime']),
      trackingUrl: serializer.fromJson<String?>(json['trackingUrl']),
      totalDeliveryFee: serializer.fromJson<double>(json['totalDeliveryFee']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'prescriptionId': serializer.toJson<int>(prescriptionId),
      'pharmacyProvider': serializer.toJson<String>(pharmacyProvider),
      'orderReferenceNumber': serializer.toJson<String?>(orderReferenceNumber),
      'orderStatus': serializer.toJson<String>(orderStatus),
      'deliveryLatitude': serializer.toJson<double?>(deliveryLatitude),
      'deliveryLongitude': serializer.toJson<double?>(deliveryLongitude),
      'deliveryAddressText': serializer.toJson<String?>(deliveryAddressText),
      'estimatedDeliveryTime':
          serializer.toJson<DateTime?>(estimatedDeliveryTime),
      'trackingUrl': serializer.toJson<String?>(trackingUrl),
      'totalDeliveryFee': serializer.toJson<double>(totalDeliveryFee),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PharmacyOrderData copyWith(
          {int? id,
          int? prescriptionId,
          String? pharmacyProvider,
          Value<String?> orderReferenceNumber = const Value.absent(),
          String? orderStatus,
          Value<double?> deliveryLatitude = const Value.absent(),
          Value<double?> deliveryLongitude = const Value.absent(),
          Value<String?> deliveryAddressText = const Value.absent(),
          Value<DateTime?> estimatedDeliveryTime = const Value.absent(),
          Value<String?> trackingUrl = const Value.absent(),
          double? totalDeliveryFee,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      PharmacyOrderData(
        id: id ?? this.id,
        prescriptionId: prescriptionId ?? this.prescriptionId,
        pharmacyProvider: pharmacyProvider ?? this.pharmacyProvider,
        orderReferenceNumber: orderReferenceNumber.present
            ? orderReferenceNumber.value
            : this.orderReferenceNumber,
        orderStatus: orderStatus ?? this.orderStatus,
        deliveryLatitude: deliveryLatitude.present
            ? deliveryLatitude.value
            : this.deliveryLatitude,
        deliveryLongitude: deliveryLongitude.present
            ? deliveryLongitude.value
            : this.deliveryLongitude,
        deliveryAddressText: deliveryAddressText.present
            ? deliveryAddressText.value
            : this.deliveryAddressText,
        estimatedDeliveryTime: estimatedDeliveryTime.present
            ? estimatedDeliveryTime.value
            : this.estimatedDeliveryTime,
        trackingUrl: trackingUrl.present ? trackingUrl.value : this.trackingUrl,
        totalDeliveryFee: totalDeliveryFee ?? this.totalDeliveryFee,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  PharmacyOrderData copyWithCompanion(PharmacyOrdersCompanion data) {
    return PharmacyOrderData(
      id: data.id.present ? data.id.value : this.id,
      prescriptionId: data.prescriptionId.present
          ? data.prescriptionId.value
          : this.prescriptionId,
      pharmacyProvider: data.pharmacyProvider.present
          ? data.pharmacyProvider.value
          : this.pharmacyProvider,
      orderReferenceNumber: data.orderReferenceNumber.present
          ? data.orderReferenceNumber.value
          : this.orderReferenceNumber,
      orderStatus:
          data.orderStatus.present ? data.orderStatus.value : this.orderStatus,
      deliveryLatitude: data.deliveryLatitude.present
          ? data.deliveryLatitude.value
          : this.deliveryLatitude,
      deliveryLongitude: data.deliveryLongitude.present
          ? data.deliveryLongitude.value
          : this.deliveryLongitude,
      deliveryAddressText: data.deliveryAddressText.present
          ? data.deliveryAddressText.value
          : this.deliveryAddressText,
      estimatedDeliveryTime: data.estimatedDeliveryTime.present
          ? data.estimatedDeliveryTime.value
          : this.estimatedDeliveryTime,
      trackingUrl:
          data.trackingUrl.present ? data.trackingUrl.value : this.trackingUrl,
      totalDeliveryFee: data.totalDeliveryFee.present
          ? data.totalDeliveryFee.value
          : this.totalDeliveryFee,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PharmacyOrderData(')
          ..write('id: $id, ')
          ..write('prescriptionId: $prescriptionId, ')
          ..write('pharmacyProvider: $pharmacyProvider, ')
          ..write('orderReferenceNumber: $orderReferenceNumber, ')
          ..write('orderStatus: $orderStatus, ')
          ..write('deliveryLatitude: $deliveryLatitude, ')
          ..write('deliveryLongitude: $deliveryLongitude, ')
          ..write('deliveryAddressText: $deliveryAddressText, ')
          ..write('estimatedDeliveryTime: $estimatedDeliveryTime, ')
          ..write('trackingUrl: $trackingUrl, ')
          ..write('totalDeliveryFee: $totalDeliveryFee, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      prescriptionId,
      pharmacyProvider,
      orderReferenceNumber,
      orderStatus,
      deliveryLatitude,
      deliveryLongitude,
      deliveryAddressText,
      estimatedDeliveryTime,
      trackingUrl,
      totalDeliveryFee,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PharmacyOrderData &&
          other.id == this.id &&
          other.prescriptionId == this.prescriptionId &&
          other.pharmacyProvider == this.pharmacyProvider &&
          other.orderReferenceNumber == this.orderReferenceNumber &&
          other.orderStatus == this.orderStatus &&
          other.deliveryLatitude == this.deliveryLatitude &&
          other.deliveryLongitude == this.deliveryLongitude &&
          other.deliveryAddressText == this.deliveryAddressText &&
          other.estimatedDeliveryTime == this.estimatedDeliveryTime &&
          other.trackingUrl == this.trackingUrl &&
          other.totalDeliveryFee == this.totalDeliveryFee &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PharmacyOrdersCompanion extends UpdateCompanion<PharmacyOrderData> {
  final Value<int> id;
  final Value<int> prescriptionId;
  final Value<String> pharmacyProvider;
  final Value<String?> orderReferenceNumber;
  final Value<String> orderStatus;
  final Value<double?> deliveryLatitude;
  final Value<double?> deliveryLongitude;
  final Value<String?> deliveryAddressText;
  final Value<DateTime?> estimatedDeliveryTime;
  final Value<String?> trackingUrl;
  final Value<double> totalDeliveryFee;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const PharmacyOrdersCompanion({
    this.id = const Value.absent(),
    this.prescriptionId = const Value.absent(),
    this.pharmacyProvider = const Value.absent(),
    this.orderReferenceNumber = const Value.absent(),
    this.orderStatus = const Value.absent(),
    this.deliveryLatitude = const Value.absent(),
    this.deliveryLongitude = const Value.absent(),
    this.deliveryAddressText = const Value.absent(),
    this.estimatedDeliveryTime = const Value.absent(),
    this.trackingUrl = const Value.absent(),
    this.totalDeliveryFee = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  PharmacyOrdersCompanion.insert({
    this.id = const Value.absent(),
    required int prescriptionId,
    required String pharmacyProvider,
    this.orderReferenceNumber = const Value.absent(),
    this.orderStatus = const Value.absent(),
    this.deliveryLatitude = const Value.absent(),
    this.deliveryLongitude = const Value.absent(),
    this.deliveryAddressText = const Value.absent(),
    this.estimatedDeliveryTime = const Value.absent(),
    this.trackingUrl = const Value.absent(),
    this.totalDeliveryFee = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : prescriptionId = Value(prescriptionId),
        pharmacyProvider = Value(pharmacyProvider);
  static Insertable<PharmacyOrderData> custom({
    Expression<int>? id,
    Expression<int>? prescriptionId,
    Expression<String>? pharmacyProvider,
    Expression<String>? orderReferenceNumber,
    Expression<String>? orderStatus,
    Expression<double>? deliveryLatitude,
    Expression<double>? deliveryLongitude,
    Expression<String>? deliveryAddressText,
    Expression<DateTime>? estimatedDeliveryTime,
    Expression<String>? trackingUrl,
    Expression<double>? totalDeliveryFee,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (prescriptionId != null) 'prescription_id': prescriptionId,
      if (pharmacyProvider != null) 'pharmacy_provider': pharmacyProvider,
      if (orderReferenceNumber != null)
        'order_reference_number': orderReferenceNumber,
      if (orderStatus != null) 'order_status': orderStatus,
      if (deliveryLatitude != null) 'delivery_latitude': deliveryLatitude,
      if (deliveryLongitude != null) 'delivery_longitude': deliveryLongitude,
      if (deliveryAddressText != null)
        'delivery_address_text': deliveryAddressText,
      if (estimatedDeliveryTime != null)
        'estimated_delivery_time': estimatedDeliveryTime,
      if (trackingUrl != null) 'tracking_url': trackingUrl,
      if (totalDeliveryFee != null) 'total_delivery_fee': totalDeliveryFee,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  PharmacyOrdersCompanion copyWith(
      {Value<int>? id,
      Value<int>? prescriptionId,
      Value<String>? pharmacyProvider,
      Value<String?>? orderReferenceNumber,
      Value<String>? orderStatus,
      Value<double?>? deliveryLatitude,
      Value<double?>? deliveryLongitude,
      Value<String?>? deliveryAddressText,
      Value<DateTime?>? estimatedDeliveryTime,
      Value<String?>? trackingUrl,
      Value<double>? totalDeliveryFee,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return PharmacyOrdersCompanion(
      id: id ?? this.id,
      prescriptionId: prescriptionId ?? this.prescriptionId,
      pharmacyProvider: pharmacyProvider ?? this.pharmacyProvider,
      orderReferenceNumber: orderReferenceNumber ?? this.orderReferenceNumber,
      orderStatus: orderStatus ?? this.orderStatus,
      deliveryLatitude: deliveryLatitude ?? this.deliveryLatitude,
      deliveryLongitude: deliveryLongitude ?? this.deliveryLongitude,
      deliveryAddressText: deliveryAddressText ?? this.deliveryAddressText,
      estimatedDeliveryTime:
          estimatedDeliveryTime ?? this.estimatedDeliveryTime,
      trackingUrl: trackingUrl ?? this.trackingUrl,
      totalDeliveryFee: totalDeliveryFee ?? this.totalDeliveryFee,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (prescriptionId.present) {
      map['prescription_id'] = Variable<int>(prescriptionId.value);
    }
    if (pharmacyProvider.present) {
      map['pharmacy_provider'] = Variable<String>(pharmacyProvider.value);
    }
    if (orderReferenceNumber.present) {
      map['order_reference_number'] =
          Variable<String>(orderReferenceNumber.value);
    }
    if (orderStatus.present) {
      map['order_status'] = Variable<String>(orderStatus.value);
    }
    if (deliveryLatitude.present) {
      map['delivery_latitude'] = Variable<double>(deliveryLatitude.value);
    }
    if (deliveryLongitude.present) {
      map['delivery_longitude'] = Variable<double>(deliveryLongitude.value);
    }
    if (deliveryAddressText.present) {
      map['delivery_address_text'] =
          Variable<String>(deliveryAddressText.value);
    }
    if (estimatedDeliveryTime.present) {
      map['estimated_delivery_time'] =
          Variable<DateTime>(estimatedDeliveryTime.value);
    }
    if (trackingUrl.present) {
      map['tracking_url'] = Variable<String>(trackingUrl.value);
    }
    if (totalDeliveryFee.present) {
      map['total_delivery_fee'] = Variable<double>(totalDeliveryFee.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PharmacyOrdersCompanion(')
          ..write('id: $id, ')
          ..write('prescriptionId: $prescriptionId, ')
          ..write('pharmacyProvider: $pharmacyProvider, ')
          ..write('orderReferenceNumber: $orderReferenceNumber, ')
          ..write('orderStatus: $orderStatus, ')
          ..write('deliveryLatitude: $deliveryLatitude, ')
          ..write('deliveryLongitude: $deliveryLongitude, ')
          ..write('deliveryAddressText: $deliveryAddressText, ')
          ..write('estimatedDeliveryTime: $estimatedDeliveryTime, ')
          ..write('trackingUrl: $trackingUrl, ')
          ..write('totalDeliveryFee: $totalDeliveryFee, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $HealthRemindersConfigTable extends HealthRemindersConfig
    with TableInfo<$HealthRemindersConfigTable, HealthReminderConfigData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthRemindersConfigTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _reminderTypeMeta =
      const VerificationMeta('reminderType');
  @override
  late final GeneratedColumn<String> reminderType = GeneratedColumn<String>(
      'reminder_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _solarTriggerEventMeta =
      const VerificationMeta('solarTriggerEvent');
  @override
  late final GeneratedColumn<String> solarTriggerEvent =
      GeneratedColumn<String>('solar_trigger_event', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _offsetMinutesMeta =
      const VerificationMeta('offsetMinutes');
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
      'offset_minutes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(20));
  static const VerificationMeta _targetDurationMinutesMeta =
      const VerificationMeta('targetDurationMinutes');
  @override
  late final GeneratedColumn<int> targetDurationMinutes = GeneratedColumn<int>(
      'target_duration_minutes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(30));
  static const VerificationMeta _isEnabledMeta =
      const VerificationMeta('isEnabled');
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
      'is_enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_enabled" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _customMessageMeta =
      const VerificationMeta('customMessage');
  @override
  late final GeneratedColumn<String> customMessage = GeneratedColumn<String>(
      'custom_message', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        reminderType,
        solarTriggerEvent,
        offsetMinutes,
        targetDurationMinutes,
        isEnabled,
        customMessage
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_reminders_config';
  @override
  VerificationContext validateIntegrity(
      Insertable<HealthReminderConfigData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('reminder_type')) {
      context.handle(
          _reminderTypeMeta,
          reminderType.isAcceptableOrUnknown(
              data['reminder_type']!, _reminderTypeMeta));
    } else if (isInserting) {
      context.missing(_reminderTypeMeta);
    }
    if (data.containsKey('solar_trigger_event')) {
      context.handle(
          _solarTriggerEventMeta,
          solarTriggerEvent.isAcceptableOrUnknown(
              data['solar_trigger_event']!, _solarTriggerEventMeta));
    } else if (isInserting) {
      context.missing(_solarTriggerEventMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
          _offsetMinutesMeta,
          offsetMinutes.isAcceptableOrUnknown(
              data['offset_minutes']!, _offsetMinutesMeta));
    }
    if (data.containsKey('target_duration_minutes')) {
      context.handle(
          _targetDurationMinutesMeta,
          targetDurationMinutes.isAcceptableOrUnknown(
              data['target_duration_minutes']!, _targetDurationMinutesMeta));
    }
    if (data.containsKey('is_enabled')) {
      context.handle(_isEnabledMeta,
          isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta));
    }
    if (data.containsKey('custom_message')) {
      context.handle(
          _customMessageMeta,
          customMessage.isAcceptableOrUnknown(
              data['custom_message']!, _customMessageMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HealthReminderConfigData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthReminderConfigData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      reminderType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reminder_type'])!,
      solarTriggerEvent: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}solar_trigger_event'])!,
      offsetMinutes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}offset_minutes'])!,
      targetDurationMinutes: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}target_duration_minutes'])!,
      isEnabled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_enabled'])!,
      customMessage: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}custom_message']),
    );
  }

  @override
  $HealthRemindersConfigTable createAlias(String alias) {
    return $HealthRemindersConfigTable(attachedDatabase, alias);
  }
}

class HealthReminderConfigData extends DataClass
    implements Insertable<HealthReminderConfigData> {
  final int id;
  final String reminderType;
  final String solarTriggerEvent;
  final int offsetMinutes;
  final int targetDurationMinutes;
  final bool isEnabled;
  final String? customMessage;
  const HealthReminderConfigData(
      {required this.id,
      required this.reminderType,
      required this.solarTriggerEvent,
      required this.offsetMinutes,
      required this.targetDurationMinutes,
      required this.isEnabled,
      this.customMessage});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['reminder_type'] = Variable<String>(reminderType);
    map['solar_trigger_event'] = Variable<String>(solarTriggerEvent);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    map['target_duration_minutes'] = Variable<int>(targetDurationMinutes);
    map['is_enabled'] = Variable<bool>(isEnabled);
    if (!nullToAbsent || customMessage != null) {
      map['custom_message'] = Variable<String>(customMessage);
    }
    return map;
  }

  HealthRemindersConfigCompanion toCompanion(bool nullToAbsent) {
    return HealthRemindersConfigCompanion(
      id: Value(id),
      reminderType: Value(reminderType),
      solarTriggerEvent: Value(solarTriggerEvent),
      offsetMinutes: Value(offsetMinutes),
      targetDurationMinutes: Value(targetDurationMinutes),
      isEnabled: Value(isEnabled),
      customMessage: customMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(customMessage),
    );
  }

  factory HealthReminderConfigData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthReminderConfigData(
      id: serializer.fromJson<int>(json['id']),
      reminderType: serializer.fromJson<String>(json['reminderType']),
      solarTriggerEvent: serializer.fromJson<String>(json['solarTriggerEvent']),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
      targetDurationMinutes:
          serializer.fromJson<int>(json['targetDurationMinutes']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
      customMessage: serializer.fromJson<String?>(json['customMessage']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'reminderType': serializer.toJson<String>(reminderType),
      'solarTriggerEvent': serializer.toJson<String>(solarTriggerEvent),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
      'targetDurationMinutes': serializer.toJson<int>(targetDurationMinutes),
      'isEnabled': serializer.toJson<bool>(isEnabled),
      'customMessage': serializer.toJson<String?>(customMessage),
    };
  }

  HealthReminderConfigData copyWith(
          {int? id,
          String? reminderType,
          String? solarTriggerEvent,
          int? offsetMinutes,
          int? targetDurationMinutes,
          bool? isEnabled,
          Value<String?> customMessage = const Value.absent()}) =>
      HealthReminderConfigData(
        id: id ?? this.id,
        reminderType: reminderType ?? this.reminderType,
        solarTriggerEvent: solarTriggerEvent ?? this.solarTriggerEvent,
        offsetMinutes: offsetMinutes ?? this.offsetMinutes,
        targetDurationMinutes:
            targetDurationMinutes ?? this.targetDurationMinutes,
        isEnabled: isEnabled ?? this.isEnabled,
        customMessage:
            customMessage.present ? customMessage.value : this.customMessage,
      );
  HealthReminderConfigData copyWithCompanion(
      HealthRemindersConfigCompanion data) {
    return HealthReminderConfigData(
      id: data.id.present ? data.id.value : this.id,
      reminderType: data.reminderType.present
          ? data.reminderType.value
          : this.reminderType,
      solarTriggerEvent: data.solarTriggerEvent.present
          ? data.solarTriggerEvent.value
          : this.solarTriggerEvent,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      targetDurationMinutes: data.targetDurationMinutes.present
          ? data.targetDurationMinutes.value
          : this.targetDurationMinutes,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
      customMessage: data.customMessage.present
          ? data.customMessage.value
          : this.customMessage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthReminderConfigData(')
          ..write('id: $id, ')
          ..write('reminderType: $reminderType, ')
          ..write('solarTriggerEvent: $solarTriggerEvent, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('targetDurationMinutes: $targetDurationMinutes, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('customMessage: $customMessage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, reminderType, solarTriggerEvent,
      offsetMinutes, targetDurationMinutes, isEnabled, customMessage);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthReminderConfigData &&
          other.id == this.id &&
          other.reminderType == this.reminderType &&
          other.solarTriggerEvent == this.solarTriggerEvent &&
          other.offsetMinutes == this.offsetMinutes &&
          other.targetDurationMinutes == this.targetDurationMinutes &&
          other.isEnabled == this.isEnabled &&
          other.customMessage == this.customMessage);
}

class HealthRemindersConfigCompanion
    extends UpdateCompanion<HealthReminderConfigData> {
  final Value<int> id;
  final Value<String> reminderType;
  final Value<String> solarTriggerEvent;
  final Value<int> offsetMinutes;
  final Value<int> targetDurationMinutes;
  final Value<bool> isEnabled;
  final Value<String?> customMessage;
  const HealthRemindersConfigCompanion({
    this.id = const Value.absent(),
    this.reminderType = const Value.absent(),
    this.solarTriggerEvent = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.targetDurationMinutes = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.customMessage = const Value.absent(),
  });
  HealthRemindersConfigCompanion.insert({
    this.id = const Value.absent(),
    required String reminderType,
    required String solarTriggerEvent,
    this.offsetMinutes = const Value.absent(),
    this.targetDurationMinutes = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.customMessage = const Value.absent(),
  })  : reminderType = Value(reminderType),
        solarTriggerEvent = Value(solarTriggerEvent);
  static Insertable<HealthReminderConfigData> custom({
    Expression<int>? id,
    Expression<String>? reminderType,
    Expression<String>? solarTriggerEvent,
    Expression<int>? offsetMinutes,
    Expression<int>? targetDurationMinutes,
    Expression<bool>? isEnabled,
    Expression<String>? customMessage,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reminderType != null) 'reminder_type': reminderType,
      if (solarTriggerEvent != null) 'solar_trigger_event': solarTriggerEvent,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (targetDurationMinutes != null)
        'target_duration_minutes': targetDurationMinutes,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (customMessage != null) 'custom_message': customMessage,
    });
  }

  HealthRemindersConfigCompanion copyWith(
      {Value<int>? id,
      Value<String>? reminderType,
      Value<String>? solarTriggerEvent,
      Value<int>? offsetMinutes,
      Value<int>? targetDurationMinutes,
      Value<bool>? isEnabled,
      Value<String?>? customMessage}) {
    return HealthRemindersConfigCompanion(
      id: id ?? this.id,
      reminderType: reminderType ?? this.reminderType,
      solarTriggerEvent: solarTriggerEvent ?? this.solarTriggerEvent,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      targetDurationMinutes:
          targetDurationMinutes ?? this.targetDurationMinutes,
      isEnabled: isEnabled ?? this.isEnabled,
      customMessage: customMessage ?? this.customMessage,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (reminderType.present) {
      map['reminder_type'] = Variable<String>(reminderType.value);
    }
    if (solarTriggerEvent.present) {
      map['solar_trigger_event'] = Variable<String>(solarTriggerEvent.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (targetDurationMinutes.present) {
      map['target_duration_minutes'] =
          Variable<int>(targetDurationMinutes.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    if (customMessage.present) {
      map['custom_message'] = Variable<String>(customMessage.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthRemindersConfigCompanion(')
          ..write('id: $id, ')
          ..write('reminderType: $reminderType, ')
          ..write('solarTriggerEvent: $solarTriggerEvent, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('targetDurationMinutes: $targetDurationMinutes, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('customMessage: $customMessage')
          ..write(')'))
        .toString();
  }
}

class $CircadianActivityLogsTable extends CircadianActivityLogs
    with TableInfo<$CircadianActivityLogsTable, CircadianActivityLogData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CircadianActivityLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _logDateMeta =
      const VerificationMeta('logDate');
  @override
  late final GeneratedColumn<DateTime> logDate = GeneratedColumn<DateTime>(
      'log_date', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _totalStepsMeta =
      const VerificationMeta('totalSteps');
  @override
  late final GeneratedColumn<int> totalSteps = GeneratedColumn<int>(
      'total_steps', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _distanceMetersMeta =
      const VerificationMeta('distanceMeters');
  @override
  late final GeneratedColumn<double> distanceMeters = GeneratedColumn<double>(
      'distance_meters', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _morningSunWalkMinutesMeta =
      const VerificationMeta('morningSunWalkMinutes');
  @override
  late final GeneratedColumn<int> morningSunWalkMinutes = GeneratedColumn<int>(
      'morning_sun_walk_minutes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _eveningWalkMinutesMeta =
      const VerificationMeta('eveningWalkMinutes');
  @override
  late final GeneratedColumn<int> eveningWalkMinutes = GeneratedColumn<int>(
      'evening_walk_minutes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _targetStepsMeta =
      const VerificationMeta('targetSteps');
  @override
  late final GeneratedColumn<int> targetSteps = GeneratedColumn<int>(
      'target_steps', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(8000));
  static const VerificationMeta _goalCompletedMeta =
      const VerificationMeta('goalCompleted');
  @override
  late final GeneratedColumn<bool> goalCompleted = GeneratedColumn<bool>(
      'goal_completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("goal_completed" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _syncedSourceMeta =
      const VerificationMeta('syncedSource');
  @override
  late final GeneratedColumn<String> syncedSource = GeneratedColumn<String>(
      'synced_source', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('DEVICE_SENSORS'));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        logDate,
        totalSteps,
        distanceMeters,
        morningSunWalkMinutes,
        eveningWalkMinutes,
        targetSteps,
        goalCompleted,
        syncedSource,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'circadian_activity_logs';
  @override
  VerificationContext validateIntegrity(
      Insertable<CircadianActivityLogData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('log_date')) {
      context.handle(_logDateMeta,
          logDate.isAcceptableOrUnknown(data['log_date']!, _logDateMeta));
    } else if (isInserting) {
      context.missing(_logDateMeta);
    }
    if (data.containsKey('total_steps')) {
      context.handle(
          _totalStepsMeta,
          totalSteps.isAcceptableOrUnknown(
              data['total_steps']!, _totalStepsMeta));
    }
    if (data.containsKey('distance_meters')) {
      context.handle(
          _distanceMetersMeta,
          distanceMeters.isAcceptableOrUnknown(
              data['distance_meters']!, _distanceMetersMeta));
    }
    if (data.containsKey('morning_sun_walk_minutes')) {
      context.handle(
          _morningSunWalkMinutesMeta,
          morningSunWalkMinutes.isAcceptableOrUnknown(
              data['morning_sun_walk_minutes']!, _morningSunWalkMinutesMeta));
    }
    if (data.containsKey('evening_walk_minutes')) {
      context.handle(
          _eveningWalkMinutesMeta,
          eveningWalkMinutes.isAcceptableOrUnknown(
              data['evening_walk_minutes']!, _eveningWalkMinutesMeta));
    }
    if (data.containsKey('target_steps')) {
      context.handle(
          _targetStepsMeta,
          targetSteps.isAcceptableOrUnknown(
              data['target_steps']!, _targetStepsMeta));
    }
    if (data.containsKey('goal_completed')) {
      context.handle(
          _goalCompletedMeta,
          goalCompleted.isAcceptableOrUnknown(
              data['goal_completed']!, _goalCompletedMeta));
    }
    if (data.containsKey('synced_source')) {
      context.handle(
          _syncedSourceMeta,
          syncedSource.isAcceptableOrUnknown(
              data['synced_source']!, _syncedSourceMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CircadianActivityLogData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CircadianActivityLogData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      logDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}log_date'])!,
      totalSteps: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_steps'])!,
      distanceMeters: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}distance_meters'])!,
      morningSunWalkMinutes: attachedDatabase.typeMapping.read(DriftSqlType.int,
          data['${effectivePrefix}morning_sun_walk_minutes'])!,
      eveningWalkMinutes: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}evening_walk_minutes'])!,
      targetSteps: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}target_steps'])!,
      goalCompleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}goal_completed'])!,
      syncedSource: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}synced_source'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $CircadianActivityLogsTable createAlias(String alias) {
    return $CircadianActivityLogsTable(attachedDatabase, alias);
  }
}

class CircadianActivityLogData extends DataClass
    implements Insertable<CircadianActivityLogData> {
  final int id;
  final DateTime logDate;
  final int totalSteps;
  final double distanceMeters;
  final int morningSunWalkMinutes;
  final int eveningWalkMinutes;
  final int targetSteps;
  final bool goalCompleted;
  final String syncedSource;
  final DateTime updatedAt;
  const CircadianActivityLogData(
      {required this.id,
      required this.logDate,
      required this.totalSteps,
      required this.distanceMeters,
      required this.morningSunWalkMinutes,
      required this.eveningWalkMinutes,
      required this.targetSteps,
      required this.goalCompleted,
      required this.syncedSource,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['log_date'] = Variable<DateTime>(logDate);
    map['total_steps'] = Variable<int>(totalSteps);
    map['distance_meters'] = Variable<double>(distanceMeters);
    map['morning_sun_walk_minutes'] = Variable<int>(morningSunWalkMinutes);
    map['evening_walk_minutes'] = Variable<int>(eveningWalkMinutes);
    map['target_steps'] = Variable<int>(targetSteps);
    map['goal_completed'] = Variable<bool>(goalCompleted);
    map['synced_source'] = Variable<String>(syncedSource);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CircadianActivityLogsCompanion toCompanion(bool nullToAbsent) {
    return CircadianActivityLogsCompanion(
      id: Value(id),
      logDate: Value(logDate),
      totalSteps: Value(totalSteps),
      distanceMeters: Value(distanceMeters),
      morningSunWalkMinutes: Value(morningSunWalkMinutes),
      eveningWalkMinutes: Value(eveningWalkMinutes),
      targetSteps: Value(targetSteps),
      goalCompleted: Value(goalCompleted),
      syncedSource: Value(syncedSource),
      updatedAt: Value(updatedAt),
    );
  }

  factory CircadianActivityLogData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CircadianActivityLogData(
      id: serializer.fromJson<int>(json['id']),
      logDate: serializer.fromJson<DateTime>(json['logDate']),
      totalSteps: serializer.fromJson<int>(json['totalSteps']),
      distanceMeters: serializer.fromJson<double>(json['distanceMeters']),
      morningSunWalkMinutes:
          serializer.fromJson<int>(json['morningSunWalkMinutes']),
      eveningWalkMinutes: serializer.fromJson<int>(json['eveningWalkMinutes']),
      targetSteps: serializer.fromJson<int>(json['targetSteps']),
      goalCompleted: serializer.fromJson<bool>(json['goalCompleted']),
      syncedSource: serializer.fromJson<String>(json['syncedSource']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'logDate': serializer.toJson<DateTime>(logDate),
      'totalSteps': serializer.toJson<int>(totalSteps),
      'distanceMeters': serializer.toJson<double>(distanceMeters),
      'morningSunWalkMinutes': serializer.toJson<int>(morningSunWalkMinutes),
      'eveningWalkMinutes': serializer.toJson<int>(eveningWalkMinutes),
      'targetSteps': serializer.toJson<int>(targetSteps),
      'goalCompleted': serializer.toJson<bool>(goalCompleted),
      'syncedSource': serializer.toJson<String>(syncedSource),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CircadianActivityLogData copyWith(
          {int? id,
          DateTime? logDate,
          int? totalSteps,
          double? distanceMeters,
          int? morningSunWalkMinutes,
          int? eveningWalkMinutes,
          int? targetSteps,
          bool? goalCompleted,
          String? syncedSource,
          DateTime? updatedAt}) =>
      CircadianActivityLogData(
        id: id ?? this.id,
        logDate: logDate ?? this.logDate,
        totalSteps: totalSteps ?? this.totalSteps,
        distanceMeters: distanceMeters ?? this.distanceMeters,
        morningSunWalkMinutes:
            morningSunWalkMinutes ?? this.morningSunWalkMinutes,
        eveningWalkMinutes: eveningWalkMinutes ?? this.eveningWalkMinutes,
        targetSteps: targetSteps ?? this.targetSteps,
        goalCompleted: goalCompleted ?? this.goalCompleted,
        syncedSource: syncedSource ?? this.syncedSource,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  CircadianActivityLogData copyWithCompanion(
      CircadianActivityLogsCompanion data) {
    return CircadianActivityLogData(
      id: data.id.present ? data.id.value : this.id,
      logDate: data.logDate.present ? data.logDate.value : this.logDate,
      totalSteps:
          data.totalSteps.present ? data.totalSteps.value : this.totalSteps,
      distanceMeters: data.distanceMeters.present
          ? data.distanceMeters.value
          : this.distanceMeters,
      morningSunWalkMinutes: data.morningSunWalkMinutes.present
          ? data.morningSunWalkMinutes.value
          : this.morningSunWalkMinutes,
      eveningWalkMinutes: data.eveningWalkMinutes.present
          ? data.eveningWalkMinutes.value
          : this.eveningWalkMinutes,
      targetSteps:
          data.targetSteps.present ? data.targetSteps.value : this.targetSteps,
      goalCompleted: data.goalCompleted.present
          ? data.goalCompleted.value
          : this.goalCompleted,
      syncedSource: data.syncedSource.present
          ? data.syncedSource.value
          : this.syncedSource,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CircadianActivityLogData(')
          ..write('id: $id, ')
          ..write('logDate: $logDate, ')
          ..write('totalSteps: $totalSteps, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('morningSunWalkMinutes: $morningSunWalkMinutes, ')
          ..write('eveningWalkMinutes: $eveningWalkMinutes, ')
          ..write('targetSteps: $targetSteps, ')
          ..write('goalCompleted: $goalCompleted, ')
          ..write('syncedSource: $syncedSource, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      logDate,
      totalSteps,
      distanceMeters,
      morningSunWalkMinutes,
      eveningWalkMinutes,
      targetSteps,
      goalCompleted,
      syncedSource,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CircadianActivityLogData &&
          other.id == this.id &&
          other.logDate == this.logDate &&
          other.totalSteps == this.totalSteps &&
          other.distanceMeters == this.distanceMeters &&
          other.morningSunWalkMinutes == this.morningSunWalkMinutes &&
          other.eveningWalkMinutes == this.eveningWalkMinutes &&
          other.targetSteps == this.targetSteps &&
          other.goalCompleted == this.goalCompleted &&
          other.syncedSource == this.syncedSource &&
          other.updatedAt == this.updatedAt);
}

class CircadianActivityLogsCompanion
    extends UpdateCompanion<CircadianActivityLogData> {
  final Value<int> id;
  final Value<DateTime> logDate;
  final Value<int> totalSteps;
  final Value<double> distanceMeters;
  final Value<int> morningSunWalkMinutes;
  final Value<int> eveningWalkMinutes;
  final Value<int> targetSteps;
  final Value<bool> goalCompleted;
  final Value<String> syncedSource;
  final Value<DateTime> updatedAt;
  const CircadianActivityLogsCompanion({
    this.id = const Value.absent(),
    this.logDate = const Value.absent(),
    this.totalSteps = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.morningSunWalkMinutes = const Value.absent(),
    this.eveningWalkMinutes = const Value.absent(),
    this.targetSteps = const Value.absent(),
    this.goalCompleted = const Value.absent(),
    this.syncedSource = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  CircadianActivityLogsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime logDate,
    this.totalSteps = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.morningSunWalkMinutes = const Value.absent(),
    this.eveningWalkMinutes = const Value.absent(),
    this.targetSteps = const Value.absent(),
    this.goalCompleted = const Value.absent(),
    this.syncedSource = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : logDate = Value(logDate);
  static Insertable<CircadianActivityLogData> custom({
    Expression<int>? id,
    Expression<DateTime>? logDate,
    Expression<int>? totalSteps,
    Expression<double>? distanceMeters,
    Expression<int>? morningSunWalkMinutes,
    Expression<int>? eveningWalkMinutes,
    Expression<int>? targetSteps,
    Expression<bool>? goalCompleted,
    Expression<String>? syncedSource,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (logDate != null) 'log_date': logDate,
      if (totalSteps != null) 'total_steps': totalSteps,
      if (distanceMeters != null) 'distance_meters': distanceMeters,
      if (morningSunWalkMinutes != null)
        'morning_sun_walk_minutes': morningSunWalkMinutes,
      if (eveningWalkMinutes != null)
        'evening_walk_minutes': eveningWalkMinutes,
      if (targetSteps != null) 'target_steps': targetSteps,
      if (goalCompleted != null) 'goal_completed': goalCompleted,
      if (syncedSource != null) 'synced_source': syncedSource,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  CircadianActivityLogsCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? logDate,
      Value<int>? totalSteps,
      Value<double>? distanceMeters,
      Value<int>? morningSunWalkMinutes,
      Value<int>? eveningWalkMinutes,
      Value<int>? targetSteps,
      Value<bool>? goalCompleted,
      Value<String>? syncedSource,
      Value<DateTime>? updatedAt}) {
    return CircadianActivityLogsCompanion(
      id: id ?? this.id,
      logDate: logDate ?? this.logDate,
      totalSteps: totalSteps ?? this.totalSteps,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      morningSunWalkMinutes:
          morningSunWalkMinutes ?? this.morningSunWalkMinutes,
      eveningWalkMinutes: eveningWalkMinutes ?? this.eveningWalkMinutes,
      targetSteps: targetSteps ?? this.targetSteps,
      goalCompleted: goalCompleted ?? this.goalCompleted,
      syncedSource: syncedSource ?? this.syncedSource,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (logDate.present) {
      map['log_date'] = Variable<DateTime>(logDate.value);
    }
    if (totalSteps.present) {
      map['total_steps'] = Variable<int>(totalSteps.value);
    }
    if (distanceMeters.present) {
      map['distance_meters'] = Variable<double>(distanceMeters.value);
    }
    if (morningSunWalkMinutes.present) {
      map['morning_sun_walk_minutes'] =
          Variable<int>(morningSunWalkMinutes.value);
    }
    if (eveningWalkMinutes.present) {
      map['evening_walk_minutes'] = Variable<int>(eveningWalkMinutes.value);
    }
    if (targetSteps.present) {
      map['target_steps'] = Variable<int>(targetSteps.value);
    }
    if (goalCompleted.present) {
      map['goal_completed'] = Variable<bool>(goalCompleted.value);
    }
    if (syncedSource.present) {
      map['synced_source'] = Variable<String>(syncedSource.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CircadianActivityLogsCompanion(')
          ..write('id: $id, ')
          ..write('logDate: $logDate, ')
          ..write('totalSteps: $totalSteps, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('morningSunWalkMinutes: $morningSunWalkMinutes, ')
          ..write('eveningWalkMinutes: $eveningWalkMinutes, ')
          ..write('targetSteps: $targetSteps, ')
          ..write('goalCompleted: $goalCompleted, ')
          ..write('syncedSource: $syncedSource, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UserLocationsTable userLocations = $UserLocationsTable(this);
  late final $PrayerTimesCacheTable prayerTimesCache =
      $PrayerTimesCacheTable(this);
  late final $HijriCalendarDaysTable hijriCalendarDays =
      $HijriCalendarDaysTable(this);
  late final $IslamicEventsTable islamicEvents = $IslamicEventsTable(this);
  late final $UserFastingLogsTable userFastingLogs =
      $UserFastingLogsTable(this);
  late final $MedicationsTable medications = $MedicationsTable(this);
  late final $MedicationSchedulesTable medicationSchedules =
      $MedicationSchedulesTable(this);
  late final $DoseLogsTable doseLogs = $DoseLogsTable(this);
  late final $WasfatyPrescriptionsTable wasfatyPrescriptions =
      $WasfatyPrescriptionsTable(this);
  late final $PrescribedItemsTable prescribedItems =
      $PrescribedItemsTable(this);
  late final $PharmacyOrdersTable pharmacyOrders = $PharmacyOrdersTable(this);
  late final $HealthRemindersConfigTable healthRemindersConfig =
      $HealthRemindersConfigTable(this);
  late final $CircadianActivityLogsTable circadianActivityLogs =
      $CircadianActivityLogsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        userLocations,
        prayerTimesCache,
        hijriCalendarDays,
        islamicEvents,
        userFastingLogs,
        medications,
        medicationSchedules,
        doseLogs,
        wasfatyPrescriptions,
        prescribedItems,
        pharmacyOrders,
        healthRemindersConfig,
        circadianActivityLogs
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('user_locations',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('prayer_times_cache', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('islamic_events',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('user_fasting_logs', kind: UpdateKind.update),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('medications',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('medication_schedules', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('medications',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('dose_logs', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('medication_schedules',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('dose_logs', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('wasfaty_prescriptions',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('prescribed_items', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('medications',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('prescribed_items', kind: UpdateKind.update),
            ],
          ),
        ],
      );
}

typedef $$UserLocationsTableCreateCompanionBuilder = UserLocationsCompanion
    Function({
  Value<int> id,
  required String name,
  required double latitude,
  required double longitude,
  Value<double> altitude,
  Value<String> timezone,
  Value<String> calculationMethod,
  Value<String> asrJuristic,
  Value<bool> isActive,
  Value<DateTime> createdAt,
});
typedef $$UserLocationsTableUpdateCompanionBuilder = UserLocationsCompanion
    Function({
  Value<int> id,
  Value<String> name,
  Value<double> latitude,
  Value<double> longitude,
  Value<double> altitude,
  Value<String> timezone,
  Value<String> calculationMethod,
  Value<String> asrJuristic,
  Value<bool> isActive,
  Value<DateTime> createdAt,
});

final class $$UserLocationsTableReferences extends BaseReferences<_$AppDatabase,
    $UserLocationsTable, UserLocationData> {
  $$UserLocationsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PrayerTimesCacheTable, List<PrayerTimesCacheData>>
      _prayerTimesCacheRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.prayerTimesCache,
              aliasName: $_aliasNameGenerator(
                  db.userLocations.id, db.prayerTimesCache.locationId));

  $$PrayerTimesCacheTableProcessedTableManager get prayerTimesCacheRefs {
    final manager =
        $$PrayerTimesCacheTableTableManager($_db, $_db.prayerTimesCache)
            .filter((f) => f.locationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_prayerTimesCacheRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$UserLocationsTableFilterComposer
    extends Composer<_$AppDatabase, $UserLocationsTable> {
  $$UserLocationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get altitude => $composableBuilder(
      column: $table.altitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get timezone => $composableBuilder(
      column: $table.timezone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get calculationMethod => $composableBuilder(
      column: $table.calculationMethod,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get asrJuristic => $composableBuilder(
      column: $table.asrJuristic, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> prayerTimesCacheRefs(
      Expression<bool> Function($$PrayerTimesCacheTableFilterComposer f) f) {
    final $$PrayerTimesCacheTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.prayerTimesCache,
        getReferencedColumn: (t) => t.locationId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PrayerTimesCacheTableFilterComposer(
              $db: $db,
              $table: $db.prayerTimesCache,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$UserLocationsTableOrderingComposer
    extends Composer<_$AppDatabase, $UserLocationsTable> {
  $$UserLocationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get altitude => $composableBuilder(
      column: $table.altitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get timezone => $composableBuilder(
      column: $table.timezone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get calculationMethod => $composableBuilder(
      column: $table.calculationMethod,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get asrJuristic => $composableBuilder(
      column: $table.asrJuristic, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$UserLocationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserLocationsTable> {
  $$UserLocationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<double> get altitude =>
      $composableBuilder(column: $table.altitude, builder: (column) => column);

  GeneratedColumn<String> get timezone =>
      $composableBuilder(column: $table.timezone, builder: (column) => column);

  GeneratedColumn<String> get calculationMethod => $composableBuilder(
      column: $table.calculationMethod, builder: (column) => column);

  GeneratedColumn<String> get asrJuristic => $composableBuilder(
      column: $table.asrJuristic, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> prayerTimesCacheRefs<T extends Object>(
      Expression<T> Function($$PrayerTimesCacheTableAnnotationComposer a) f) {
    final $$PrayerTimesCacheTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.prayerTimesCache,
        getReferencedColumn: (t) => t.locationId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PrayerTimesCacheTableAnnotationComposer(
              $db: $db,
              $table: $db.prayerTimesCache,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$UserLocationsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserLocationsTable,
    UserLocationData,
    $$UserLocationsTableFilterComposer,
    $$UserLocationsTableOrderingComposer,
    $$UserLocationsTableAnnotationComposer,
    $$UserLocationsTableCreateCompanionBuilder,
    $$UserLocationsTableUpdateCompanionBuilder,
    (UserLocationData, $$UserLocationsTableReferences),
    UserLocationData,
    PrefetchHooks Function({bool prayerTimesCacheRefs})> {
  $$UserLocationsTableTableManager(_$AppDatabase db, $UserLocationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserLocationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserLocationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserLocationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<double> latitude = const Value.absent(),
            Value<double> longitude = const Value.absent(),
            Value<double> altitude = const Value.absent(),
            Value<String> timezone = const Value.absent(),
            Value<String> calculationMethod = const Value.absent(),
            Value<String> asrJuristic = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              UserLocationsCompanion(
            id: id,
            name: name,
            latitude: latitude,
            longitude: longitude,
            altitude: altitude,
            timezone: timezone,
            calculationMethod: calculationMethod,
            asrJuristic: asrJuristic,
            isActive: isActive,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required double latitude,
            required double longitude,
            Value<double> altitude = const Value.absent(),
            Value<String> timezone = const Value.absent(),
            Value<String> calculationMethod = const Value.absent(),
            Value<String> asrJuristic = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              UserLocationsCompanion.insert(
            id: id,
            name: name,
            latitude: latitude,
            longitude: longitude,
            altitude: altitude,
            timezone: timezone,
            calculationMethod: calculationMethod,
            asrJuristic: asrJuristic,
            isActive: isActive,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$UserLocationsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({prayerTimesCacheRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (prayerTimesCacheRefs) db.prayerTimesCache
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (prayerTimesCacheRefs)
                    await $_getPrefetchedData<UserLocationData,
                            $UserLocationsTable, PrayerTimesCacheData>(
                        currentTable: table,
                        referencedTable: $$UserLocationsTableReferences
                            ._prayerTimesCacheRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UserLocationsTableReferences(db, table, p0)
                                .prayerTimesCacheRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.locationId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$UserLocationsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserLocationsTable,
    UserLocationData,
    $$UserLocationsTableFilterComposer,
    $$UserLocationsTableOrderingComposer,
    $$UserLocationsTableAnnotationComposer,
    $$UserLocationsTableCreateCompanionBuilder,
    $$UserLocationsTableUpdateCompanionBuilder,
    (UserLocationData, $$UserLocationsTableReferences),
    UserLocationData,
    PrefetchHooks Function({bool prayerTimesCacheRefs})>;
typedef $$PrayerTimesCacheTableCreateCompanionBuilder
    = PrayerTimesCacheCompanion Function({
  Value<int> id,
  required int locationId,
  required DateTime dateGregorian,
  required DateTime fajrTime,
  required DateTime shurooqTime,
  required DateTime dhuhrTime,
  required DateTime asrTime,
  required DateTime maghribTime,
  required DateTime ishaTime,
  required DateTime qiyamLastThird,
  required DateTime solarNoon,
  required double qiblaAngle,
  Value<DateTime> createdAt,
});
typedef $$PrayerTimesCacheTableUpdateCompanionBuilder
    = PrayerTimesCacheCompanion Function({
  Value<int> id,
  Value<int> locationId,
  Value<DateTime> dateGregorian,
  Value<DateTime> fajrTime,
  Value<DateTime> shurooqTime,
  Value<DateTime> dhuhrTime,
  Value<DateTime> asrTime,
  Value<DateTime> maghribTime,
  Value<DateTime> ishaTime,
  Value<DateTime> qiyamLastThird,
  Value<DateTime> solarNoon,
  Value<double> qiblaAngle,
  Value<DateTime> createdAt,
});

final class $$PrayerTimesCacheTableReferences extends BaseReferences<
    _$AppDatabase, $PrayerTimesCacheTable, PrayerTimesCacheData> {
  $$PrayerTimesCacheTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $UserLocationsTable _locationIdTable(_$AppDatabase db) =>
      db.userLocations.createAlias($_aliasNameGenerator(
          db.prayerTimesCache.locationId, db.userLocations.id));

  $$UserLocationsTableProcessedTableManager get locationId {
    final $_column = $_itemColumn<int>('location_id')!;

    final manager = $$UserLocationsTableTableManager($_db, $_db.userLocations)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_locationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$PrayerTimesCacheTableFilterComposer
    extends Composer<_$AppDatabase, $PrayerTimesCacheTable> {
  $$PrayerTimesCacheTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dateGregorian => $composableBuilder(
      column: $table.dateGregorian, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get fajrTime => $composableBuilder(
      column: $table.fajrTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get shurooqTime => $composableBuilder(
      column: $table.shurooqTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dhuhrTime => $composableBuilder(
      column: $table.dhuhrTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get asrTime => $composableBuilder(
      column: $table.asrTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get maghribTime => $composableBuilder(
      column: $table.maghribTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get ishaTime => $composableBuilder(
      column: $table.ishaTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get qiyamLastThird => $composableBuilder(
      column: $table.qiyamLastThird,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get solarNoon => $composableBuilder(
      column: $table.solarNoon, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get qiblaAngle => $composableBuilder(
      column: $table.qiblaAngle, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$UserLocationsTableFilterComposer get locationId {
    final $$UserLocationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.locationId,
        referencedTable: $db.userLocations,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserLocationsTableFilterComposer(
              $db: $db,
              $table: $db.userLocations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PrayerTimesCacheTableOrderingComposer
    extends Composer<_$AppDatabase, $PrayerTimesCacheTable> {
  $$PrayerTimesCacheTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dateGregorian => $composableBuilder(
      column: $table.dateGregorian,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get fajrTime => $composableBuilder(
      column: $table.fajrTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get shurooqTime => $composableBuilder(
      column: $table.shurooqTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dhuhrTime => $composableBuilder(
      column: $table.dhuhrTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get asrTime => $composableBuilder(
      column: $table.asrTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get maghribTime => $composableBuilder(
      column: $table.maghribTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get ishaTime => $composableBuilder(
      column: $table.ishaTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get qiyamLastThird => $composableBuilder(
      column: $table.qiyamLastThird,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get solarNoon => $composableBuilder(
      column: $table.solarNoon, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get qiblaAngle => $composableBuilder(
      column: $table.qiblaAngle, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$UserLocationsTableOrderingComposer get locationId {
    final $$UserLocationsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.locationId,
        referencedTable: $db.userLocations,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserLocationsTableOrderingComposer(
              $db: $db,
              $table: $db.userLocations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PrayerTimesCacheTableAnnotationComposer
    extends Composer<_$AppDatabase, $PrayerTimesCacheTable> {
  $$PrayerTimesCacheTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get dateGregorian => $composableBuilder(
      column: $table.dateGregorian, builder: (column) => column);

  GeneratedColumn<DateTime> get fajrTime =>
      $composableBuilder(column: $table.fajrTime, builder: (column) => column);

  GeneratedColumn<DateTime> get shurooqTime => $composableBuilder(
      column: $table.shurooqTime, builder: (column) => column);

  GeneratedColumn<DateTime> get dhuhrTime =>
      $composableBuilder(column: $table.dhuhrTime, builder: (column) => column);

  GeneratedColumn<DateTime> get asrTime =>
      $composableBuilder(column: $table.asrTime, builder: (column) => column);

  GeneratedColumn<DateTime> get maghribTime => $composableBuilder(
      column: $table.maghribTime, builder: (column) => column);

  GeneratedColumn<DateTime> get ishaTime =>
      $composableBuilder(column: $table.ishaTime, builder: (column) => column);

  GeneratedColumn<DateTime> get qiyamLastThird => $composableBuilder(
      column: $table.qiyamLastThird, builder: (column) => column);

  GeneratedColumn<DateTime> get solarNoon =>
      $composableBuilder(column: $table.solarNoon, builder: (column) => column);

  GeneratedColumn<double> get qiblaAngle => $composableBuilder(
      column: $table.qiblaAngle, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$UserLocationsTableAnnotationComposer get locationId {
    final $$UserLocationsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.locationId,
        referencedTable: $db.userLocations,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserLocationsTableAnnotationComposer(
              $db: $db,
              $table: $db.userLocations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PrayerTimesCacheTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PrayerTimesCacheTable,
    PrayerTimesCacheData,
    $$PrayerTimesCacheTableFilterComposer,
    $$PrayerTimesCacheTableOrderingComposer,
    $$PrayerTimesCacheTableAnnotationComposer,
    $$PrayerTimesCacheTableCreateCompanionBuilder,
    $$PrayerTimesCacheTableUpdateCompanionBuilder,
    (PrayerTimesCacheData, $$PrayerTimesCacheTableReferences),
    PrayerTimesCacheData,
    PrefetchHooks Function({bool locationId})> {
  $$PrayerTimesCacheTableTableManager(
      _$AppDatabase db, $PrayerTimesCacheTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrayerTimesCacheTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrayerTimesCacheTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrayerTimesCacheTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> locationId = const Value.absent(),
            Value<DateTime> dateGregorian = const Value.absent(),
            Value<DateTime> fajrTime = const Value.absent(),
            Value<DateTime> shurooqTime = const Value.absent(),
            Value<DateTime> dhuhrTime = const Value.absent(),
            Value<DateTime> asrTime = const Value.absent(),
            Value<DateTime> maghribTime = const Value.absent(),
            Value<DateTime> ishaTime = const Value.absent(),
            Value<DateTime> qiyamLastThird = const Value.absent(),
            Value<DateTime> solarNoon = const Value.absent(),
            Value<double> qiblaAngle = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              PrayerTimesCacheCompanion(
            id: id,
            locationId: locationId,
            dateGregorian: dateGregorian,
            fajrTime: fajrTime,
            shurooqTime: shurooqTime,
            dhuhrTime: dhuhrTime,
            asrTime: asrTime,
            maghribTime: maghribTime,
            ishaTime: ishaTime,
            qiyamLastThird: qiyamLastThird,
            solarNoon: solarNoon,
            qiblaAngle: qiblaAngle,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int locationId,
            required DateTime dateGregorian,
            required DateTime fajrTime,
            required DateTime shurooqTime,
            required DateTime dhuhrTime,
            required DateTime asrTime,
            required DateTime maghribTime,
            required DateTime ishaTime,
            required DateTime qiyamLastThird,
            required DateTime solarNoon,
            required double qiblaAngle,
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              PrayerTimesCacheCompanion.insert(
            id: id,
            locationId: locationId,
            dateGregorian: dateGregorian,
            fajrTime: fajrTime,
            shurooqTime: shurooqTime,
            dhuhrTime: dhuhrTime,
            asrTime: asrTime,
            maghribTime: maghribTime,
            ishaTime: ishaTime,
            qiyamLastThird: qiyamLastThird,
            solarNoon: solarNoon,
            qiblaAngle: qiblaAngle,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$PrayerTimesCacheTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({locationId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (locationId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.locationId,
                    referencedTable:
                        $$PrayerTimesCacheTableReferences._locationIdTable(db),
                    referencedColumn: $$PrayerTimesCacheTableReferences
                        ._locationIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$PrayerTimesCacheTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PrayerTimesCacheTable,
    PrayerTimesCacheData,
    $$PrayerTimesCacheTableFilterComposer,
    $$PrayerTimesCacheTableOrderingComposer,
    $$PrayerTimesCacheTableAnnotationComposer,
    $$PrayerTimesCacheTableCreateCompanionBuilder,
    $$PrayerTimesCacheTableUpdateCompanionBuilder,
    (PrayerTimesCacheData, $$PrayerTimesCacheTableReferences),
    PrayerTimesCacheData,
    PrefetchHooks Function({bool locationId})>;
typedef $$HijriCalendarDaysTableCreateCompanionBuilder
    = HijriCalendarDaysCompanion Function({
  Value<int> id,
  required DateTime gregorianDate,
  required int hijriYear,
  required int hijriMonth,
  required int hijriDay,
  required String moonPhaseCode,
  Value<double?> moonIlluminationPercent,
  Value<bool> isSightVerified,
});
typedef $$HijriCalendarDaysTableUpdateCompanionBuilder
    = HijriCalendarDaysCompanion Function({
  Value<int> id,
  Value<DateTime> gregorianDate,
  Value<int> hijriYear,
  Value<int> hijriMonth,
  Value<int> hijriDay,
  Value<String> moonPhaseCode,
  Value<double?> moonIlluminationPercent,
  Value<bool> isSightVerified,
});

class $$HijriCalendarDaysTableFilterComposer
    extends Composer<_$AppDatabase, $HijriCalendarDaysTable> {
  $$HijriCalendarDaysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get gregorianDate => $composableBuilder(
      column: $table.gregorianDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get hijriYear => $composableBuilder(
      column: $table.hijriYear, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get hijriMonth => $composableBuilder(
      column: $table.hijriMonth, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get hijriDay => $composableBuilder(
      column: $table.hijriDay, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get moonPhaseCode => $composableBuilder(
      column: $table.moonPhaseCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get moonIlluminationPercent => $composableBuilder(
      column: $table.moonIlluminationPercent,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isSightVerified => $composableBuilder(
      column: $table.isSightVerified,
      builder: (column) => ColumnFilters(column));
}

class $$HijriCalendarDaysTableOrderingComposer
    extends Composer<_$AppDatabase, $HijriCalendarDaysTable> {
  $$HijriCalendarDaysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get gregorianDate => $composableBuilder(
      column: $table.gregorianDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get hijriYear => $composableBuilder(
      column: $table.hijriYear, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get hijriMonth => $composableBuilder(
      column: $table.hijriMonth, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get hijriDay => $composableBuilder(
      column: $table.hijriDay, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get moonPhaseCode => $composableBuilder(
      column: $table.moonPhaseCode,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get moonIlluminationPercent => $composableBuilder(
      column: $table.moonIlluminationPercent,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isSightVerified => $composableBuilder(
      column: $table.isSightVerified,
      builder: (column) => ColumnOrderings(column));
}

class $$HijriCalendarDaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $HijriCalendarDaysTable> {
  $$HijriCalendarDaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get gregorianDate => $composableBuilder(
      column: $table.gregorianDate, builder: (column) => column);

  GeneratedColumn<int> get hijriYear =>
      $composableBuilder(column: $table.hijriYear, builder: (column) => column);

  GeneratedColumn<int> get hijriMonth => $composableBuilder(
      column: $table.hijriMonth, builder: (column) => column);

  GeneratedColumn<int> get hijriDay =>
      $composableBuilder(column: $table.hijriDay, builder: (column) => column);

  GeneratedColumn<String> get moonPhaseCode => $composableBuilder(
      column: $table.moonPhaseCode, builder: (column) => column);

  GeneratedColumn<double> get moonIlluminationPercent => $composableBuilder(
      column: $table.moonIlluminationPercent, builder: (column) => column);

  GeneratedColumn<bool> get isSightVerified => $composableBuilder(
      column: $table.isSightVerified, builder: (column) => column);
}

class $$HijriCalendarDaysTableTableManager extends RootTableManager<
    _$AppDatabase,
    $HijriCalendarDaysTable,
    HijriCalendarDayData,
    $$HijriCalendarDaysTableFilterComposer,
    $$HijriCalendarDaysTableOrderingComposer,
    $$HijriCalendarDaysTableAnnotationComposer,
    $$HijriCalendarDaysTableCreateCompanionBuilder,
    $$HijriCalendarDaysTableUpdateCompanionBuilder,
    (
      HijriCalendarDayData,
      BaseReferences<_$AppDatabase, $HijriCalendarDaysTable,
          HijriCalendarDayData>
    ),
    HijriCalendarDayData,
    PrefetchHooks Function()> {
  $$HijriCalendarDaysTableTableManager(
      _$AppDatabase db, $HijriCalendarDaysTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HijriCalendarDaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HijriCalendarDaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HijriCalendarDaysTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> gregorianDate = const Value.absent(),
            Value<int> hijriYear = const Value.absent(),
            Value<int> hijriMonth = const Value.absent(),
            Value<int> hijriDay = const Value.absent(),
            Value<String> moonPhaseCode = const Value.absent(),
            Value<double?> moonIlluminationPercent = const Value.absent(),
            Value<bool> isSightVerified = const Value.absent(),
          }) =>
              HijriCalendarDaysCompanion(
            id: id,
            gregorianDate: gregorianDate,
            hijriYear: hijriYear,
            hijriMonth: hijriMonth,
            hijriDay: hijriDay,
            moonPhaseCode: moonPhaseCode,
            moonIlluminationPercent: moonIlluminationPercent,
            isSightVerified: isSightVerified,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime gregorianDate,
            required int hijriYear,
            required int hijriMonth,
            required int hijriDay,
            required String moonPhaseCode,
            Value<double?> moonIlluminationPercent = const Value.absent(),
            Value<bool> isSightVerified = const Value.absent(),
          }) =>
              HijriCalendarDaysCompanion.insert(
            id: id,
            gregorianDate: gregorianDate,
            hijriYear: hijriYear,
            hijriMonth: hijriMonth,
            hijriDay: hijriDay,
            moonPhaseCode: moonPhaseCode,
            moonIlluminationPercent: moonIlluminationPercent,
            isSightVerified: isSightVerified,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$HijriCalendarDaysTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $HijriCalendarDaysTable,
    HijriCalendarDayData,
    $$HijriCalendarDaysTableFilterComposer,
    $$HijriCalendarDaysTableOrderingComposer,
    $$HijriCalendarDaysTableAnnotationComposer,
    $$HijriCalendarDaysTableCreateCompanionBuilder,
    $$HijriCalendarDaysTableUpdateCompanionBuilder,
    (
      HijriCalendarDayData,
      BaseReferences<_$AppDatabase, $HijriCalendarDaysTable,
          HijriCalendarDayData>
    ),
    HijriCalendarDayData,
    PrefetchHooks Function()>;
typedef $$IslamicEventsTableCreateCompanionBuilder = IslamicEventsCompanion
    Function({
  Value<int> id,
  required String titleAr,
  required String titleEn,
  required String eventType,
  required int hijriMonth,
  required int hijriDay,
  Value<int> durationDays,
  Value<int> leadNotificationHours,
  Value<String?> description,
  Value<bool> isEnabled,
});
typedef $$IslamicEventsTableUpdateCompanionBuilder = IslamicEventsCompanion
    Function({
  Value<int> id,
  Value<String> titleAr,
  Value<String> titleEn,
  Value<String> eventType,
  Value<int> hijriMonth,
  Value<int> hijriDay,
  Value<int> durationDays,
  Value<int> leadNotificationHours,
  Value<String?> description,
  Value<bool> isEnabled,
});

final class $$IslamicEventsTableReferences extends BaseReferences<_$AppDatabase,
    $IslamicEventsTable, IslamicEventData> {
  $$IslamicEventsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$UserFastingLogsTable, List<UserFastingLogData>>
      _userFastingLogsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.userFastingLogs,
              aliasName: $_aliasNameGenerator(
                  db.islamicEvents.id, db.userFastingLogs.eventId));

  $$UserFastingLogsTableProcessedTableManager get userFastingLogsRefs {
    final manager =
        $$UserFastingLogsTableTableManager($_db, $_db.userFastingLogs)
            .filter((f) => f.eventId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_userFastingLogsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$IslamicEventsTableFilterComposer
    extends Composer<_$AppDatabase, $IslamicEventsTable> {
  $$IslamicEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get titleAr => $composableBuilder(
      column: $table.titleAr, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get titleEn => $composableBuilder(
      column: $table.titleEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get eventType => $composableBuilder(
      column: $table.eventType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get hijriMonth => $composableBuilder(
      column: $table.hijriMonth, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get hijriDay => $composableBuilder(
      column: $table.hijriDay, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationDays => $composableBuilder(
      column: $table.durationDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get leadNotificationHours => $composableBuilder(
      column: $table.leadNotificationHours,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isEnabled => $composableBuilder(
      column: $table.isEnabled, builder: (column) => ColumnFilters(column));

  Expression<bool> userFastingLogsRefs(
      Expression<bool> Function($$UserFastingLogsTableFilterComposer f) f) {
    final $$UserFastingLogsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.userFastingLogs,
        getReferencedColumn: (t) => t.eventId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserFastingLogsTableFilterComposer(
              $db: $db,
              $table: $db.userFastingLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$IslamicEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $IslamicEventsTable> {
  $$IslamicEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get titleAr => $composableBuilder(
      column: $table.titleAr, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get titleEn => $composableBuilder(
      column: $table.titleEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get eventType => $composableBuilder(
      column: $table.eventType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get hijriMonth => $composableBuilder(
      column: $table.hijriMonth, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get hijriDay => $composableBuilder(
      column: $table.hijriDay, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationDays => $composableBuilder(
      column: $table.durationDays,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get leadNotificationHours => $composableBuilder(
      column: $table.leadNotificationHours,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
      column: $table.isEnabled, builder: (column) => ColumnOrderings(column));
}

class $$IslamicEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $IslamicEventsTable> {
  $$IslamicEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get titleAr =>
      $composableBuilder(column: $table.titleAr, builder: (column) => column);

  GeneratedColumn<String> get titleEn =>
      $composableBuilder(column: $table.titleEn, builder: (column) => column);

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<int> get hijriMonth => $composableBuilder(
      column: $table.hijriMonth, builder: (column) => column);

  GeneratedColumn<int> get hijriDay =>
      $composableBuilder(column: $table.hijriDay, builder: (column) => column);

  GeneratedColumn<int> get durationDays => $composableBuilder(
      column: $table.durationDays, builder: (column) => column);

  GeneratedColumn<int> get leadNotificationHours => $composableBuilder(
      column: $table.leadNotificationHours, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  Expression<T> userFastingLogsRefs<T extends Object>(
      Expression<T> Function($$UserFastingLogsTableAnnotationComposer a) f) {
    final $$UserFastingLogsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.userFastingLogs,
        getReferencedColumn: (t) => t.eventId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserFastingLogsTableAnnotationComposer(
              $db: $db,
              $table: $db.userFastingLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$IslamicEventsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $IslamicEventsTable,
    IslamicEventData,
    $$IslamicEventsTableFilterComposer,
    $$IslamicEventsTableOrderingComposer,
    $$IslamicEventsTableAnnotationComposer,
    $$IslamicEventsTableCreateCompanionBuilder,
    $$IslamicEventsTableUpdateCompanionBuilder,
    (IslamicEventData, $$IslamicEventsTableReferences),
    IslamicEventData,
    PrefetchHooks Function({bool userFastingLogsRefs})> {
  $$IslamicEventsTableTableManager(_$AppDatabase db, $IslamicEventsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IslamicEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IslamicEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IslamicEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> titleAr = const Value.absent(),
            Value<String> titleEn = const Value.absent(),
            Value<String> eventType = const Value.absent(),
            Value<int> hijriMonth = const Value.absent(),
            Value<int> hijriDay = const Value.absent(),
            Value<int> durationDays = const Value.absent(),
            Value<int> leadNotificationHours = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<bool> isEnabled = const Value.absent(),
          }) =>
              IslamicEventsCompanion(
            id: id,
            titleAr: titleAr,
            titleEn: titleEn,
            eventType: eventType,
            hijriMonth: hijriMonth,
            hijriDay: hijriDay,
            durationDays: durationDays,
            leadNotificationHours: leadNotificationHours,
            description: description,
            isEnabled: isEnabled,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String titleAr,
            required String titleEn,
            required String eventType,
            required int hijriMonth,
            required int hijriDay,
            Value<int> durationDays = const Value.absent(),
            Value<int> leadNotificationHours = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<bool> isEnabled = const Value.absent(),
          }) =>
              IslamicEventsCompanion.insert(
            id: id,
            titleAr: titleAr,
            titleEn: titleEn,
            eventType: eventType,
            hijriMonth: hijriMonth,
            hijriDay: hijriDay,
            durationDays: durationDays,
            leadNotificationHours: leadNotificationHours,
            description: description,
            isEnabled: isEnabled,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$IslamicEventsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({userFastingLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (userFastingLogsRefs) db.userFastingLogs
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (userFastingLogsRefs)
                    await $_getPrefetchedData<IslamicEventData,
                            $IslamicEventsTable, UserFastingLogData>(
                        currentTable: table,
                        referencedTable: $$IslamicEventsTableReferences
                            ._userFastingLogsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$IslamicEventsTableReferences(db, table, p0)
                                .userFastingLogsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.eventId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$IslamicEventsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $IslamicEventsTable,
    IslamicEventData,
    $$IslamicEventsTableFilterComposer,
    $$IslamicEventsTableOrderingComposer,
    $$IslamicEventsTableAnnotationComposer,
    $$IslamicEventsTableCreateCompanionBuilder,
    $$IslamicEventsTableUpdateCompanionBuilder,
    (IslamicEventData, $$IslamicEventsTableReferences),
    IslamicEventData,
    PrefetchHooks Function({bool userFastingLogsRefs})>;
typedef $$UserFastingLogsTableCreateCompanionBuilder = UserFastingLogsCompanion
    Function({
  Value<int> id,
  required DateTime gregorianDate,
  Value<int?> eventId,
  required String fastingType,
  Value<String> status,
  Value<String?> notes,
  Value<DateTime> createdAt,
});
typedef $$UserFastingLogsTableUpdateCompanionBuilder = UserFastingLogsCompanion
    Function({
  Value<int> id,
  Value<DateTime> gregorianDate,
  Value<int?> eventId,
  Value<String> fastingType,
  Value<String> status,
  Value<String?> notes,
  Value<DateTime> createdAt,
});

final class $$UserFastingLogsTableReferences extends BaseReferences<
    _$AppDatabase, $UserFastingLogsTable, UserFastingLogData> {
  $$UserFastingLogsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $IslamicEventsTable _eventIdTable(_$AppDatabase db) =>
      db.islamicEvents.createAlias($_aliasNameGenerator(
          db.userFastingLogs.eventId, db.islamicEvents.id));

  $$IslamicEventsTableProcessedTableManager? get eventId {
    final $_column = $_itemColumn<int>('event_id');
    if ($_column == null) return null;
    final manager = $$IslamicEventsTableTableManager($_db, $_db.islamicEvents)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_eventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$UserFastingLogsTableFilterComposer
    extends Composer<_$AppDatabase, $UserFastingLogsTable> {
  $$UserFastingLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get gregorianDate => $composableBuilder(
      column: $table.gregorianDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fastingType => $composableBuilder(
      column: $table.fastingType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$IslamicEventsTableFilterComposer get eventId {
    final $$IslamicEventsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.eventId,
        referencedTable: $db.islamicEvents,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$IslamicEventsTableFilterComposer(
              $db: $db,
              $table: $db.islamicEvents,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$UserFastingLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $UserFastingLogsTable> {
  $$UserFastingLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get gregorianDate => $composableBuilder(
      column: $table.gregorianDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fastingType => $composableBuilder(
      column: $table.fastingType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$IslamicEventsTableOrderingComposer get eventId {
    final $$IslamicEventsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.eventId,
        referencedTable: $db.islamicEvents,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$IslamicEventsTableOrderingComposer(
              $db: $db,
              $table: $db.islamicEvents,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$UserFastingLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserFastingLogsTable> {
  $$UserFastingLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get gregorianDate => $composableBuilder(
      column: $table.gregorianDate, builder: (column) => column);

  GeneratedColumn<String> get fastingType => $composableBuilder(
      column: $table.fastingType, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$IslamicEventsTableAnnotationComposer get eventId {
    final $$IslamicEventsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.eventId,
        referencedTable: $db.islamicEvents,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$IslamicEventsTableAnnotationComposer(
              $db: $db,
              $table: $db.islamicEvents,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$UserFastingLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserFastingLogsTable,
    UserFastingLogData,
    $$UserFastingLogsTableFilterComposer,
    $$UserFastingLogsTableOrderingComposer,
    $$UserFastingLogsTableAnnotationComposer,
    $$UserFastingLogsTableCreateCompanionBuilder,
    $$UserFastingLogsTableUpdateCompanionBuilder,
    (UserFastingLogData, $$UserFastingLogsTableReferences),
    UserFastingLogData,
    PrefetchHooks Function({bool eventId})> {
  $$UserFastingLogsTableTableManager(
      _$AppDatabase db, $UserFastingLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserFastingLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserFastingLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserFastingLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> gregorianDate = const Value.absent(),
            Value<int?> eventId = const Value.absent(),
            Value<String> fastingType = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              UserFastingLogsCompanion(
            id: id,
            gregorianDate: gregorianDate,
            eventId: eventId,
            fastingType: fastingType,
            status: status,
            notes: notes,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime gregorianDate,
            Value<int?> eventId = const Value.absent(),
            required String fastingType,
            Value<String> status = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              UserFastingLogsCompanion.insert(
            id: id,
            gregorianDate: gregorianDate,
            eventId: eventId,
            fastingType: fastingType,
            status: status,
            notes: notes,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$UserFastingLogsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({eventId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (eventId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.eventId,
                    referencedTable:
                        $$UserFastingLogsTableReferences._eventIdTable(db),
                    referencedColumn:
                        $$UserFastingLogsTableReferences._eventIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$UserFastingLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserFastingLogsTable,
    UserFastingLogData,
    $$UserFastingLogsTableFilterComposer,
    $$UserFastingLogsTableOrderingComposer,
    $$UserFastingLogsTableAnnotationComposer,
    $$UserFastingLogsTableCreateCompanionBuilder,
    $$UserFastingLogsTableUpdateCompanionBuilder,
    (UserFastingLogData, $$UserFastingLogsTableReferences),
    UserFastingLogData,
    PrefetchHooks Function({bool eventId})>;
typedef $$MedicationsTableCreateCompanionBuilder = MedicationsCompanion
    Function({
  Value<int> id,
  required String tradeName,
  Value<String?> genericName,
  required String dosageForm,
  required double strengthValue,
  required String strengthUnit,
  Value<int> currentStock,
  Value<int> lowStockThreshold,
  Value<bool> isCriticalReminder,
  Value<String?> instructions,
  Value<bool> isActive,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});
typedef $$MedicationsTableUpdateCompanionBuilder = MedicationsCompanion
    Function({
  Value<int> id,
  Value<String> tradeName,
  Value<String?> genericName,
  Value<String> dosageForm,
  Value<double> strengthValue,
  Value<String> strengthUnit,
  Value<int> currentStock,
  Value<int> lowStockThreshold,
  Value<bool> isCriticalReminder,
  Value<String?> instructions,
  Value<bool> isActive,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$MedicationsTableReferences
    extends BaseReferences<_$AppDatabase, $MedicationsTable, MedicationData> {
  $$MedicationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MedicationSchedulesTable,
      List<MedicationScheduleData>> _medicationSchedulesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.medicationSchedules,
          aliasName: $_aliasNameGenerator(
              db.medications.id, db.medicationSchedules.medicationId));

  $$MedicationSchedulesTableProcessedTableManager get medicationSchedulesRefs {
    final manager = $$MedicationSchedulesTableTableManager(
            $_db, $_db.medicationSchedules)
        .filter((f) => f.medicationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_medicationSchedulesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DoseLogsTable, List<DoseLogData>>
      _doseLogsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.doseLogs,
              aliasName: $_aliasNameGenerator(
                  db.medications.id, db.doseLogs.medicationId));

  $$DoseLogsTableProcessedTableManager get doseLogsRefs {
    final manager = $$DoseLogsTableTableManager($_db, $_db.doseLogs)
        .filter((f) => f.medicationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_doseLogsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PrescribedItemsTable, List<PrescribedItemData>>
      _prescribedItemsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.prescribedItems,
              aliasName: $_aliasNameGenerator(
                  db.medications.id, db.prescribedItems.matchedMedicationId));

  $$PrescribedItemsTableProcessedTableManager get prescribedItemsRefs {
    final manager =
        $$PrescribedItemsTableTableManager($_db, $_db.prescribedItems).filter(
            (f) =>
                f.matchedMedicationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_prescribedItemsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$MedicationsTableFilterComposer
    extends Composer<_$AppDatabase, $MedicationsTable> {
  $$MedicationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tradeName => $composableBuilder(
      column: $table.tradeName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get genericName => $composableBuilder(
      column: $table.genericName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dosageForm => $composableBuilder(
      column: $table.dosageForm, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get strengthValue => $composableBuilder(
      column: $table.strengthValue, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get strengthUnit => $composableBuilder(
      column: $table.strengthUnit, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get currentStock => $composableBuilder(
      column: $table.currentStock, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lowStockThreshold => $composableBuilder(
      column: $table.lowStockThreshold,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCriticalReminder => $composableBuilder(
      column: $table.isCriticalReminder,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get instructions => $composableBuilder(
      column: $table.instructions, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> medicationSchedulesRefs(
      Expression<bool> Function($$MedicationSchedulesTableFilterComposer f) f) {
    final $$MedicationSchedulesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.medicationSchedules,
        getReferencedColumn: (t) => t.medicationId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MedicationSchedulesTableFilterComposer(
              $db: $db,
              $table: $db.medicationSchedules,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> doseLogsRefs(
      Expression<bool> Function($$DoseLogsTableFilterComposer f) f) {
    final $$DoseLogsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.doseLogs,
        getReferencedColumn: (t) => t.medicationId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoseLogsTableFilterComposer(
              $db: $db,
              $table: $db.doseLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> prescribedItemsRefs(
      Expression<bool> Function($$PrescribedItemsTableFilterComposer f) f) {
    final $$PrescribedItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.prescribedItems,
        getReferencedColumn: (t) => t.matchedMedicationId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PrescribedItemsTableFilterComposer(
              $db: $db,
              $table: $db.prescribedItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MedicationsTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicationsTable> {
  $$MedicationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tradeName => $composableBuilder(
      column: $table.tradeName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get genericName => $composableBuilder(
      column: $table.genericName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dosageForm => $composableBuilder(
      column: $table.dosageForm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get strengthValue => $composableBuilder(
      column: $table.strengthValue,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get strengthUnit => $composableBuilder(
      column: $table.strengthUnit,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get currentStock => $composableBuilder(
      column: $table.currentStock,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lowStockThreshold => $composableBuilder(
      column: $table.lowStockThreshold,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCriticalReminder => $composableBuilder(
      column: $table.isCriticalReminder,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get instructions => $composableBuilder(
      column: $table.instructions,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$MedicationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicationsTable> {
  $$MedicationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tradeName =>
      $composableBuilder(column: $table.tradeName, builder: (column) => column);

  GeneratedColumn<String> get genericName => $composableBuilder(
      column: $table.genericName, builder: (column) => column);

  GeneratedColumn<String> get dosageForm => $composableBuilder(
      column: $table.dosageForm, builder: (column) => column);

  GeneratedColumn<double> get strengthValue => $composableBuilder(
      column: $table.strengthValue, builder: (column) => column);

  GeneratedColumn<String> get strengthUnit => $composableBuilder(
      column: $table.strengthUnit, builder: (column) => column);

  GeneratedColumn<int> get currentStock => $composableBuilder(
      column: $table.currentStock, builder: (column) => column);

  GeneratedColumn<int> get lowStockThreshold => $composableBuilder(
      column: $table.lowStockThreshold, builder: (column) => column);

  GeneratedColumn<bool> get isCriticalReminder => $composableBuilder(
      column: $table.isCriticalReminder, builder: (column) => column);

  GeneratedColumn<String> get instructions => $composableBuilder(
      column: $table.instructions, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> medicationSchedulesRefs<T extends Object>(
      Expression<T> Function($$MedicationSchedulesTableAnnotationComposer a)
          f) {
    final $$MedicationSchedulesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.medicationSchedules,
            getReferencedColumn: (t) => t.medicationId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$MedicationSchedulesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.medicationSchedules,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> doseLogsRefs<T extends Object>(
      Expression<T> Function($$DoseLogsTableAnnotationComposer a) f) {
    final $$DoseLogsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.doseLogs,
        getReferencedColumn: (t) => t.medicationId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoseLogsTableAnnotationComposer(
              $db: $db,
              $table: $db.doseLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> prescribedItemsRefs<T extends Object>(
      Expression<T> Function($$PrescribedItemsTableAnnotationComposer a) f) {
    final $$PrescribedItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.prescribedItems,
        getReferencedColumn: (t) => t.matchedMedicationId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PrescribedItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.prescribedItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MedicationsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MedicationsTable,
    MedicationData,
    $$MedicationsTableFilterComposer,
    $$MedicationsTableOrderingComposer,
    $$MedicationsTableAnnotationComposer,
    $$MedicationsTableCreateCompanionBuilder,
    $$MedicationsTableUpdateCompanionBuilder,
    (MedicationData, $$MedicationsTableReferences),
    MedicationData,
    PrefetchHooks Function(
        {bool medicationSchedulesRefs,
        bool doseLogsRefs,
        bool prescribedItemsRefs})> {
  $$MedicationsTableTableManager(_$AppDatabase db, $MedicationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> tradeName = const Value.absent(),
            Value<String?> genericName = const Value.absent(),
            Value<String> dosageForm = const Value.absent(),
            Value<double> strengthValue = const Value.absent(),
            Value<String> strengthUnit = const Value.absent(),
            Value<int> currentStock = const Value.absent(),
            Value<int> lowStockThreshold = const Value.absent(),
            Value<bool> isCriticalReminder = const Value.absent(),
            Value<String?> instructions = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              MedicationsCompanion(
            id: id,
            tradeName: tradeName,
            genericName: genericName,
            dosageForm: dosageForm,
            strengthValue: strengthValue,
            strengthUnit: strengthUnit,
            currentStock: currentStock,
            lowStockThreshold: lowStockThreshold,
            isCriticalReminder: isCriticalReminder,
            instructions: instructions,
            isActive: isActive,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String tradeName,
            Value<String?> genericName = const Value.absent(),
            required String dosageForm,
            required double strengthValue,
            required String strengthUnit,
            Value<int> currentStock = const Value.absent(),
            Value<int> lowStockThreshold = const Value.absent(),
            Value<bool> isCriticalReminder = const Value.absent(),
            Value<String?> instructions = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              MedicationsCompanion.insert(
            id: id,
            tradeName: tradeName,
            genericName: genericName,
            dosageForm: dosageForm,
            strengthValue: strengthValue,
            strengthUnit: strengthUnit,
            currentStock: currentStock,
            lowStockThreshold: lowStockThreshold,
            isCriticalReminder: isCriticalReminder,
            instructions: instructions,
            isActive: isActive,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$MedicationsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {medicationSchedulesRefs = false,
              doseLogsRefs = false,
              prescribedItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (medicationSchedulesRefs) db.medicationSchedules,
                if (doseLogsRefs) db.doseLogs,
                if (prescribedItemsRefs) db.prescribedItems
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (medicationSchedulesRefs)
                    await $_getPrefetchedData<MedicationData, $MedicationsTable,
                            MedicationScheduleData>(
                        currentTable: table,
                        referencedTable: $$MedicationsTableReferences
                            ._medicationSchedulesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MedicationsTableReferences(db, table, p0)
                                .medicationSchedulesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.medicationId == item.id),
                        typedResults: items),
                  if (doseLogsRefs)
                    await $_getPrefetchedData<MedicationData, $MedicationsTable,
                            DoseLogData>(
                        currentTable: table,
                        referencedTable:
                            $$MedicationsTableReferences._doseLogsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MedicationsTableReferences(db, table, p0)
                                .doseLogsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.medicationId == item.id),
                        typedResults: items),
                  if (prescribedItemsRefs)
                    await $_getPrefetchedData<MedicationData, $MedicationsTable,
                            PrescribedItemData>(
                        currentTable: table,
                        referencedTable: $$MedicationsTableReferences
                            ._prescribedItemsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MedicationsTableReferences(db, table, p0)
                                .prescribedItemsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.matchedMedicationId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$MedicationsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MedicationsTable,
    MedicationData,
    $$MedicationsTableFilterComposer,
    $$MedicationsTableOrderingComposer,
    $$MedicationsTableAnnotationComposer,
    $$MedicationsTableCreateCompanionBuilder,
    $$MedicationsTableUpdateCompanionBuilder,
    (MedicationData, $$MedicationsTableReferences),
    MedicationData,
    PrefetchHooks Function(
        {bool medicationSchedulesRefs,
        bool doseLogsRefs,
        bool prescribedItemsRefs})>;
typedef $$MedicationSchedulesTableCreateCompanionBuilder
    = MedicationSchedulesCompanion Function({
  Value<int> id,
  required int medicationId,
  required String timingReference,
  Value<int> offsetMinutes,
  Value<String?> exactTimeFallback,
  Value<int> daysOfWeekBitmask,
  Value<double> doseQuantity,
  Value<String> mealRelation,
  required DateTime startDate,
  Value<DateTime?> endDate,
});
typedef $$MedicationSchedulesTableUpdateCompanionBuilder
    = MedicationSchedulesCompanion Function({
  Value<int> id,
  Value<int> medicationId,
  Value<String> timingReference,
  Value<int> offsetMinutes,
  Value<String?> exactTimeFallback,
  Value<int> daysOfWeekBitmask,
  Value<double> doseQuantity,
  Value<String> mealRelation,
  Value<DateTime> startDate,
  Value<DateTime?> endDate,
});

final class $$MedicationSchedulesTableReferences extends BaseReferences<
    _$AppDatabase, $MedicationSchedulesTable, MedicationScheduleData> {
  $$MedicationSchedulesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $MedicationsTable _medicationIdTable(_$AppDatabase db) =>
      db.medications.createAlias($_aliasNameGenerator(
          db.medicationSchedules.medicationId, db.medications.id));

  $$MedicationsTableProcessedTableManager get medicationId {
    final $_column = $_itemColumn<int>('medication_id')!;

    final manager = $$MedicationsTableTableManager($_db, $_db.medications)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_medicationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$DoseLogsTable, List<DoseLogData>>
      _doseLogsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.doseLogs,
              aliasName: $_aliasNameGenerator(
                  db.medicationSchedules.id, db.doseLogs.scheduleId));

  $$DoseLogsTableProcessedTableManager get doseLogsRefs {
    final manager = $$DoseLogsTableTableManager($_db, $_db.doseLogs)
        .filter((f) => f.scheduleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_doseLogsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$MedicationSchedulesTableFilterComposer
    extends Composer<_$AppDatabase, $MedicationSchedulesTable> {
  $$MedicationSchedulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get timingReference => $composableBuilder(
      column: $table.timingReference,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get offsetMinutes => $composableBuilder(
      column: $table.offsetMinutes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get exactTimeFallback => $composableBuilder(
      column: $table.exactTimeFallback,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get daysOfWeekBitmask => $composableBuilder(
      column: $table.daysOfWeekBitmask,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get doseQuantity => $composableBuilder(
      column: $table.doseQuantity, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mealRelation => $composableBuilder(
      column: $table.mealRelation, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnFilters(column));

  $$MedicationsTableFilterComposer get medicationId {
    final $$MedicationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.medicationId,
        referencedTable: $db.medications,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MedicationsTableFilterComposer(
              $db: $db,
              $table: $db.medications,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> doseLogsRefs(
      Expression<bool> Function($$DoseLogsTableFilterComposer f) f) {
    final $$DoseLogsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.doseLogs,
        getReferencedColumn: (t) => t.scheduleId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoseLogsTableFilterComposer(
              $db: $db,
              $table: $db.doseLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MedicationSchedulesTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicationSchedulesTable> {
  $$MedicationSchedulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get timingReference => $composableBuilder(
      column: $table.timingReference,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get offsetMinutes => $composableBuilder(
      column: $table.offsetMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get exactTimeFallback => $composableBuilder(
      column: $table.exactTimeFallback,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get daysOfWeekBitmask => $composableBuilder(
      column: $table.daysOfWeekBitmask,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get doseQuantity => $composableBuilder(
      column: $table.doseQuantity,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mealRelation => $composableBuilder(
      column: $table.mealRelation,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnOrderings(column));

  $$MedicationsTableOrderingComposer get medicationId {
    final $$MedicationsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.medicationId,
        referencedTable: $db.medications,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MedicationsTableOrderingComposer(
              $db: $db,
              $table: $db.medications,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MedicationSchedulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicationSchedulesTable> {
  $$MedicationSchedulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get timingReference => $composableBuilder(
      column: $table.timingReference, builder: (column) => column);

  GeneratedColumn<int> get offsetMinutes => $composableBuilder(
      column: $table.offsetMinutes, builder: (column) => column);

  GeneratedColumn<String> get exactTimeFallback => $composableBuilder(
      column: $table.exactTimeFallback, builder: (column) => column);

  GeneratedColumn<int> get daysOfWeekBitmask => $composableBuilder(
      column: $table.daysOfWeekBitmask, builder: (column) => column);

  GeneratedColumn<double> get doseQuantity => $composableBuilder(
      column: $table.doseQuantity, builder: (column) => column);

  GeneratedColumn<String> get mealRelation => $composableBuilder(
      column: $table.mealRelation, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  $$MedicationsTableAnnotationComposer get medicationId {
    final $$MedicationsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.medicationId,
        referencedTable: $db.medications,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MedicationsTableAnnotationComposer(
              $db: $db,
              $table: $db.medications,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> doseLogsRefs<T extends Object>(
      Expression<T> Function($$DoseLogsTableAnnotationComposer a) f) {
    final $$DoseLogsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.doseLogs,
        getReferencedColumn: (t) => t.scheduleId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DoseLogsTableAnnotationComposer(
              $db: $db,
              $table: $db.doseLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MedicationSchedulesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MedicationSchedulesTable,
    MedicationScheduleData,
    $$MedicationSchedulesTableFilterComposer,
    $$MedicationSchedulesTableOrderingComposer,
    $$MedicationSchedulesTableAnnotationComposer,
    $$MedicationSchedulesTableCreateCompanionBuilder,
    $$MedicationSchedulesTableUpdateCompanionBuilder,
    (MedicationScheduleData, $$MedicationSchedulesTableReferences),
    MedicationScheduleData,
    PrefetchHooks Function({bool medicationId, bool doseLogsRefs})> {
  $$MedicationSchedulesTableTableManager(
      _$AppDatabase db, $MedicationSchedulesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicationSchedulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicationSchedulesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicationSchedulesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> medicationId = const Value.absent(),
            Value<String> timingReference = const Value.absent(),
            Value<int> offsetMinutes = const Value.absent(),
            Value<String?> exactTimeFallback = const Value.absent(),
            Value<int> daysOfWeekBitmask = const Value.absent(),
            Value<double> doseQuantity = const Value.absent(),
            Value<String> mealRelation = const Value.absent(),
            Value<DateTime> startDate = const Value.absent(),
            Value<DateTime?> endDate = const Value.absent(),
          }) =>
              MedicationSchedulesCompanion(
            id: id,
            medicationId: medicationId,
            timingReference: timingReference,
            offsetMinutes: offsetMinutes,
            exactTimeFallback: exactTimeFallback,
            daysOfWeekBitmask: daysOfWeekBitmask,
            doseQuantity: doseQuantity,
            mealRelation: mealRelation,
            startDate: startDate,
            endDate: endDate,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int medicationId,
            required String timingReference,
            Value<int> offsetMinutes = const Value.absent(),
            Value<String?> exactTimeFallback = const Value.absent(),
            Value<int> daysOfWeekBitmask = const Value.absent(),
            Value<double> doseQuantity = const Value.absent(),
            Value<String> mealRelation = const Value.absent(),
            required DateTime startDate,
            Value<DateTime?> endDate = const Value.absent(),
          }) =>
              MedicationSchedulesCompanion.insert(
            id: id,
            medicationId: medicationId,
            timingReference: timingReference,
            offsetMinutes: offsetMinutes,
            exactTimeFallback: exactTimeFallback,
            daysOfWeekBitmask: daysOfWeekBitmask,
            doseQuantity: doseQuantity,
            mealRelation: mealRelation,
            startDate: startDate,
            endDate: endDate,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$MedicationSchedulesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {medicationId = false, doseLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (doseLogsRefs) db.doseLogs],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (medicationId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.medicationId,
                    referencedTable: $$MedicationSchedulesTableReferences
                        ._medicationIdTable(db),
                    referencedColumn: $$MedicationSchedulesTableReferences
                        ._medicationIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (doseLogsRefs)
                    await $_getPrefetchedData<MedicationScheduleData,
                            $MedicationSchedulesTable, DoseLogData>(
                        currentTable: table,
                        referencedTable: $$MedicationSchedulesTableReferences
                            ._doseLogsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MedicationSchedulesTableReferences(db, table, p0)
                                .doseLogsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.scheduleId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$MedicationSchedulesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MedicationSchedulesTable,
    MedicationScheduleData,
    $$MedicationSchedulesTableFilterComposer,
    $$MedicationSchedulesTableOrderingComposer,
    $$MedicationSchedulesTableAnnotationComposer,
    $$MedicationSchedulesTableCreateCompanionBuilder,
    $$MedicationSchedulesTableUpdateCompanionBuilder,
    (MedicationScheduleData, $$MedicationSchedulesTableReferences),
    MedicationScheduleData,
    PrefetchHooks Function({bool medicationId, bool doseLogsRefs})>;
typedef $$DoseLogsTableCreateCompanionBuilder = DoseLogsCompanion Function({
  Value<int> id,
  required int medicationId,
  required int scheduleId,
  required DateTime scheduledTime,
  Value<DateTime?> actualTime,
  Value<String> status,
  Value<int> snoozeCount,
  Value<String?> notes,
});
typedef $$DoseLogsTableUpdateCompanionBuilder = DoseLogsCompanion Function({
  Value<int> id,
  Value<int> medicationId,
  Value<int> scheduleId,
  Value<DateTime> scheduledTime,
  Value<DateTime?> actualTime,
  Value<String> status,
  Value<int> snoozeCount,
  Value<String?> notes,
});

final class $$DoseLogsTableReferences
    extends BaseReferences<_$AppDatabase, $DoseLogsTable, DoseLogData> {
  $$DoseLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MedicationsTable _medicationIdTable(_$AppDatabase db) =>
      db.medications.createAlias(
          $_aliasNameGenerator(db.doseLogs.medicationId, db.medications.id));

  $$MedicationsTableProcessedTableManager get medicationId {
    final $_column = $_itemColumn<int>('medication_id')!;

    final manager = $$MedicationsTableTableManager($_db, $_db.medications)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_medicationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $MedicationSchedulesTable _scheduleIdTable(_$AppDatabase db) =>
      db.medicationSchedules.createAlias($_aliasNameGenerator(
          db.doseLogs.scheduleId, db.medicationSchedules.id));

  $$MedicationSchedulesTableProcessedTableManager get scheduleId {
    final $_column = $_itemColumn<int>('schedule_id')!;

    final manager =
        $$MedicationSchedulesTableTableManager($_db, $_db.medicationSchedules)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_scheduleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$DoseLogsTableFilterComposer
    extends Composer<_$AppDatabase, $DoseLogsTable> {
  $$DoseLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get scheduledTime => $composableBuilder(
      column: $table.scheduledTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get actualTime => $composableBuilder(
      column: $table.actualTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get snoozeCount => $composableBuilder(
      column: $table.snoozeCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  $$MedicationsTableFilterComposer get medicationId {
    final $$MedicationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.medicationId,
        referencedTable: $db.medications,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MedicationsTableFilterComposer(
              $db: $db,
              $table: $db.medications,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$MedicationSchedulesTableFilterComposer get scheduleId {
    final $$MedicationSchedulesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.scheduleId,
        referencedTable: $db.medicationSchedules,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MedicationSchedulesTableFilterComposer(
              $db: $db,
              $table: $db.medicationSchedules,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DoseLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $DoseLogsTable> {
  $$DoseLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get scheduledTime => $composableBuilder(
      column: $table.scheduledTime,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get actualTime => $composableBuilder(
      column: $table.actualTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get snoozeCount => $composableBuilder(
      column: $table.snoozeCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  $$MedicationsTableOrderingComposer get medicationId {
    final $$MedicationsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.medicationId,
        referencedTable: $db.medications,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MedicationsTableOrderingComposer(
              $db: $db,
              $table: $db.medications,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$MedicationSchedulesTableOrderingComposer get scheduleId {
    final $$MedicationSchedulesTableOrderingComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.scheduleId,
            referencedTable: $db.medicationSchedules,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$MedicationSchedulesTableOrderingComposer(
                  $db: $db,
                  $table: $db.medicationSchedules,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$DoseLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DoseLogsTable> {
  $$DoseLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get scheduledTime => $composableBuilder(
      column: $table.scheduledTime, builder: (column) => column);

  GeneratedColumn<DateTime> get actualTime => $composableBuilder(
      column: $table.actualTime, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get snoozeCount => $composableBuilder(
      column: $table.snoozeCount, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$MedicationsTableAnnotationComposer get medicationId {
    final $$MedicationsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.medicationId,
        referencedTable: $db.medications,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MedicationsTableAnnotationComposer(
              $db: $db,
              $table: $db.medications,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$MedicationSchedulesTableAnnotationComposer get scheduleId {
    final $$MedicationSchedulesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.scheduleId,
            referencedTable: $db.medicationSchedules,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$MedicationSchedulesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.medicationSchedules,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$DoseLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DoseLogsTable,
    DoseLogData,
    $$DoseLogsTableFilterComposer,
    $$DoseLogsTableOrderingComposer,
    $$DoseLogsTableAnnotationComposer,
    $$DoseLogsTableCreateCompanionBuilder,
    $$DoseLogsTableUpdateCompanionBuilder,
    (DoseLogData, $$DoseLogsTableReferences),
    DoseLogData,
    PrefetchHooks Function({bool medicationId, bool scheduleId})> {
  $$DoseLogsTableTableManager(_$AppDatabase db, $DoseLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DoseLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DoseLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DoseLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> medicationId = const Value.absent(),
            Value<int> scheduleId = const Value.absent(),
            Value<DateTime> scheduledTime = const Value.absent(),
            Value<DateTime?> actualTime = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> snoozeCount = const Value.absent(),
            Value<String?> notes = const Value.absent(),
          }) =>
              DoseLogsCompanion(
            id: id,
            medicationId: medicationId,
            scheduleId: scheduleId,
            scheduledTime: scheduledTime,
            actualTime: actualTime,
            status: status,
            snoozeCount: snoozeCount,
            notes: notes,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int medicationId,
            required int scheduleId,
            required DateTime scheduledTime,
            Value<DateTime?> actualTime = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> snoozeCount = const Value.absent(),
            Value<String?> notes = const Value.absent(),
          }) =>
              DoseLogsCompanion.insert(
            id: id,
            medicationId: medicationId,
            scheduleId: scheduleId,
            scheduledTime: scheduledTime,
            actualTime: actualTime,
            status: status,
            snoozeCount: snoozeCount,
            notes: notes,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$DoseLogsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({medicationId = false, scheduleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (medicationId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.medicationId,
                    referencedTable:
                        $$DoseLogsTableReferences._medicationIdTable(db),
                    referencedColumn:
                        $$DoseLogsTableReferences._medicationIdTable(db).id,
                  ) as T;
                }
                if (scheduleId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.scheduleId,
                    referencedTable:
                        $$DoseLogsTableReferences._scheduleIdTable(db),
                    referencedColumn:
                        $$DoseLogsTableReferences._scheduleIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$DoseLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DoseLogsTable,
    DoseLogData,
    $$DoseLogsTableFilterComposer,
    $$DoseLogsTableOrderingComposer,
    $$DoseLogsTableAnnotationComposer,
    $$DoseLogsTableCreateCompanionBuilder,
    $$DoseLogsTableUpdateCompanionBuilder,
    (DoseLogData, $$DoseLogsTableReferences),
    DoseLogData,
    PrefetchHooks Function({bool medicationId, bool scheduleId})>;
typedef $$WasfatyPrescriptionsTableCreateCompanionBuilder
    = WasfatyPrescriptionsCompanion Function({
  Value<int> id,
  required String prescriptionNumber,
  Value<String?> otpCode,
  Value<String?> nationalIdHash,
  Value<String?> clinicOrHospitalName,
  Value<String?> doctorName,
  Value<DateTime?> issueDate,
  Value<DateTime?> expiryDate,
  required String rawSmsContent,
  Value<String> processingStatus,
  Value<DateTime> createdAt,
});
typedef $$WasfatyPrescriptionsTableUpdateCompanionBuilder
    = WasfatyPrescriptionsCompanion Function({
  Value<int> id,
  Value<String> prescriptionNumber,
  Value<String?> otpCode,
  Value<String?> nationalIdHash,
  Value<String?> clinicOrHospitalName,
  Value<String?> doctorName,
  Value<DateTime?> issueDate,
  Value<DateTime?> expiryDate,
  Value<String> rawSmsContent,
  Value<String> processingStatus,
  Value<DateTime> createdAt,
});

final class $$WasfatyPrescriptionsTableReferences extends BaseReferences<
    _$AppDatabase, $WasfatyPrescriptionsTable, WasfatyPrescriptionData> {
  $$WasfatyPrescriptionsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PrescribedItemsTable, List<PrescribedItemData>>
      _prescribedItemsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.prescribedItems,
              aliasName: $_aliasNameGenerator(db.wasfatyPrescriptions.id,
                  db.prescribedItems.prescriptionId));

  $$PrescribedItemsTableProcessedTableManager get prescribedItemsRefs {
    final manager = $$PrescribedItemsTableTableManager(
            $_db, $_db.prescribedItems)
        .filter((f) => f.prescriptionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_prescribedItemsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PharmacyOrdersTable, List<PharmacyOrderData>>
      _pharmacyOrdersRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.pharmacyOrders,
              aliasName: $_aliasNameGenerator(db.wasfatyPrescriptions.id,
                  db.pharmacyOrders.prescriptionId));

  $$PharmacyOrdersTableProcessedTableManager get pharmacyOrdersRefs {
    final manager = $$PharmacyOrdersTableTableManager($_db, $_db.pharmacyOrders)
        .filter((f) => f.prescriptionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_pharmacyOrdersRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$WasfatyPrescriptionsTableFilterComposer
    extends Composer<_$AppDatabase, $WasfatyPrescriptionsTable> {
  $$WasfatyPrescriptionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get prescriptionNumber => $composableBuilder(
      column: $table.prescriptionNumber,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get otpCode => $composableBuilder(
      column: $table.otpCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nationalIdHash => $composableBuilder(
      column: $table.nationalIdHash,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clinicOrHospitalName => $composableBuilder(
      column: $table.clinicOrHospitalName,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get doctorName => $composableBuilder(
      column: $table.doctorName, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get issueDate => $composableBuilder(
      column: $table.issueDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get expiryDate => $composableBuilder(
      column: $table.expiryDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rawSmsContent => $composableBuilder(
      column: $table.rawSmsContent, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get processingStatus => $composableBuilder(
      column: $table.processingStatus,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> prescribedItemsRefs(
      Expression<bool> Function($$PrescribedItemsTableFilterComposer f) f) {
    final $$PrescribedItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.prescribedItems,
        getReferencedColumn: (t) => t.prescriptionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PrescribedItemsTableFilterComposer(
              $db: $db,
              $table: $db.prescribedItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> pharmacyOrdersRefs(
      Expression<bool> Function($$PharmacyOrdersTableFilterComposer f) f) {
    final $$PharmacyOrdersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.pharmacyOrders,
        getReferencedColumn: (t) => t.prescriptionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PharmacyOrdersTableFilterComposer(
              $db: $db,
              $table: $db.pharmacyOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WasfatyPrescriptionsTableOrderingComposer
    extends Composer<_$AppDatabase, $WasfatyPrescriptionsTable> {
  $$WasfatyPrescriptionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get prescriptionNumber => $composableBuilder(
      column: $table.prescriptionNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get otpCode => $composableBuilder(
      column: $table.otpCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nationalIdHash => $composableBuilder(
      column: $table.nationalIdHash,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clinicOrHospitalName => $composableBuilder(
      column: $table.clinicOrHospitalName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get doctorName => $composableBuilder(
      column: $table.doctorName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get issueDate => $composableBuilder(
      column: $table.issueDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get expiryDate => $composableBuilder(
      column: $table.expiryDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rawSmsContent => $composableBuilder(
      column: $table.rawSmsContent,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get processingStatus => $composableBuilder(
      column: $table.processingStatus,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$WasfatyPrescriptionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WasfatyPrescriptionsTable> {
  $$WasfatyPrescriptionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get prescriptionNumber => $composableBuilder(
      column: $table.prescriptionNumber, builder: (column) => column);

  GeneratedColumn<String> get otpCode =>
      $composableBuilder(column: $table.otpCode, builder: (column) => column);

  GeneratedColumn<String> get nationalIdHash => $composableBuilder(
      column: $table.nationalIdHash, builder: (column) => column);

  GeneratedColumn<String> get clinicOrHospitalName => $composableBuilder(
      column: $table.clinicOrHospitalName, builder: (column) => column);

  GeneratedColumn<String> get doctorName => $composableBuilder(
      column: $table.doctorName, builder: (column) => column);

  GeneratedColumn<DateTime> get issueDate =>
      $composableBuilder(column: $table.issueDate, builder: (column) => column);

  GeneratedColumn<DateTime> get expiryDate => $composableBuilder(
      column: $table.expiryDate, builder: (column) => column);

  GeneratedColumn<String> get rawSmsContent => $composableBuilder(
      column: $table.rawSmsContent, builder: (column) => column);

  GeneratedColumn<String> get processingStatus => $composableBuilder(
      column: $table.processingStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> prescribedItemsRefs<T extends Object>(
      Expression<T> Function($$PrescribedItemsTableAnnotationComposer a) f) {
    final $$PrescribedItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.prescribedItems,
        getReferencedColumn: (t) => t.prescriptionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PrescribedItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.prescribedItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> pharmacyOrdersRefs<T extends Object>(
      Expression<T> Function($$PharmacyOrdersTableAnnotationComposer a) f) {
    final $$PharmacyOrdersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.pharmacyOrders,
        getReferencedColumn: (t) => t.prescriptionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PharmacyOrdersTableAnnotationComposer(
              $db: $db,
              $table: $db.pharmacyOrders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WasfatyPrescriptionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WasfatyPrescriptionsTable,
    WasfatyPrescriptionData,
    $$WasfatyPrescriptionsTableFilterComposer,
    $$WasfatyPrescriptionsTableOrderingComposer,
    $$WasfatyPrescriptionsTableAnnotationComposer,
    $$WasfatyPrescriptionsTableCreateCompanionBuilder,
    $$WasfatyPrescriptionsTableUpdateCompanionBuilder,
    (WasfatyPrescriptionData, $$WasfatyPrescriptionsTableReferences),
    WasfatyPrescriptionData,
    PrefetchHooks Function(
        {bool prescribedItemsRefs, bool pharmacyOrdersRefs})> {
  $$WasfatyPrescriptionsTableTableManager(
      _$AppDatabase db, $WasfatyPrescriptionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WasfatyPrescriptionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WasfatyPrescriptionsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WasfatyPrescriptionsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> prescriptionNumber = const Value.absent(),
            Value<String?> otpCode = const Value.absent(),
            Value<String?> nationalIdHash = const Value.absent(),
            Value<String?> clinicOrHospitalName = const Value.absent(),
            Value<String?> doctorName = const Value.absent(),
            Value<DateTime?> issueDate = const Value.absent(),
            Value<DateTime?> expiryDate = const Value.absent(),
            Value<String> rawSmsContent = const Value.absent(),
            Value<String> processingStatus = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              WasfatyPrescriptionsCompanion(
            id: id,
            prescriptionNumber: prescriptionNumber,
            otpCode: otpCode,
            nationalIdHash: nationalIdHash,
            clinicOrHospitalName: clinicOrHospitalName,
            doctorName: doctorName,
            issueDate: issueDate,
            expiryDate: expiryDate,
            rawSmsContent: rawSmsContent,
            processingStatus: processingStatus,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String prescriptionNumber,
            Value<String?> otpCode = const Value.absent(),
            Value<String?> nationalIdHash = const Value.absent(),
            Value<String?> clinicOrHospitalName = const Value.absent(),
            Value<String?> doctorName = const Value.absent(),
            Value<DateTime?> issueDate = const Value.absent(),
            Value<DateTime?> expiryDate = const Value.absent(),
            required String rawSmsContent,
            Value<String> processingStatus = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              WasfatyPrescriptionsCompanion.insert(
            id: id,
            prescriptionNumber: prescriptionNumber,
            otpCode: otpCode,
            nationalIdHash: nationalIdHash,
            clinicOrHospitalName: clinicOrHospitalName,
            doctorName: doctorName,
            issueDate: issueDate,
            expiryDate: expiryDate,
            rawSmsContent: rawSmsContent,
            processingStatus: processingStatus,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$WasfatyPrescriptionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {prescribedItemsRefs = false, pharmacyOrdersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (prescribedItemsRefs) db.prescribedItems,
                if (pharmacyOrdersRefs) db.pharmacyOrders
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (prescribedItemsRefs)
                    await $_getPrefetchedData<WasfatyPrescriptionData,
                            $WasfatyPrescriptionsTable, PrescribedItemData>(
                        currentTable: table,
                        referencedTable: $$WasfatyPrescriptionsTableReferences
                            ._prescribedItemsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WasfatyPrescriptionsTableReferences(db, table, p0)
                                .prescribedItemsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.prescriptionId == item.id),
                        typedResults: items),
                  if (pharmacyOrdersRefs)
                    await $_getPrefetchedData<WasfatyPrescriptionData,
                            $WasfatyPrescriptionsTable, PharmacyOrderData>(
                        currentTable: table,
                        referencedTable: $$WasfatyPrescriptionsTableReferences
                            ._pharmacyOrdersRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WasfatyPrescriptionsTableReferences(db, table, p0)
                                .pharmacyOrdersRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.prescriptionId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$WasfatyPrescriptionsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $WasfatyPrescriptionsTable,
        WasfatyPrescriptionData,
        $$WasfatyPrescriptionsTableFilterComposer,
        $$WasfatyPrescriptionsTableOrderingComposer,
        $$WasfatyPrescriptionsTableAnnotationComposer,
        $$WasfatyPrescriptionsTableCreateCompanionBuilder,
        $$WasfatyPrescriptionsTableUpdateCompanionBuilder,
        (WasfatyPrescriptionData, $$WasfatyPrescriptionsTableReferences),
        WasfatyPrescriptionData,
        PrefetchHooks Function(
            {bool prescribedItemsRefs, bool pharmacyOrdersRefs})>;
typedef $$PrescribedItemsTableCreateCompanionBuilder = PrescribedItemsCompanion
    Function({
  Value<int> id,
  required int prescriptionId,
  required String rawDrugText,
  Value<int?> matchedMedicationId,
  Value<int> prescribedQuantity,
  Value<int?> durationInDays,
  Value<String?> dosageInstructions,
});
typedef $$PrescribedItemsTableUpdateCompanionBuilder = PrescribedItemsCompanion
    Function({
  Value<int> id,
  Value<int> prescriptionId,
  Value<String> rawDrugText,
  Value<int?> matchedMedicationId,
  Value<int> prescribedQuantity,
  Value<int?> durationInDays,
  Value<String?> dosageInstructions,
});

final class $$PrescribedItemsTableReferences extends BaseReferences<
    _$AppDatabase, $PrescribedItemsTable, PrescribedItemData> {
  $$PrescribedItemsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $WasfatyPrescriptionsTable _prescriptionIdTable(_$AppDatabase db) =>
      db.wasfatyPrescriptions.createAlias($_aliasNameGenerator(
          db.prescribedItems.prescriptionId, db.wasfatyPrescriptions.id));

  $$WasfatyPrescriptionsTableProcessedTableManager get prescriptionId {
    final $_column = $_itemColumn<int>('prescription_id')!;

    final manager =
        $$WasfatyPrescriptionsTableTableManager($_db, $_db.wasfatyPrescriptions)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_prescriptionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $MedicationsTable _matchedMedicationIdTable(_$AppDatabase db) =>
      db.medications.createAlias($_aliasNameGenerator(
          db.prescribedItems.matchedMedicationId, db.medications.id));

  $$MedicationsTableProcessedTableManager? get matchedMedicationId {
    final $_column = $_itemColumn<int>('matched_medication_id');
    if ($_column == null) return null;
    final manager = $$MedicationsTableTableManager($_db, $_db.medications)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_matchedMedicationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$PrescribedItemsTableFilterComposer
    extends Composer<_$AppDatabase, $PrescribedItemsTable> {
  $$PrescribedItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rawDrugText => $composableBuilder(
      column: $table.rawDrugText, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get prescribedQuantity => $composableBuilder(
      column: $table.prescribedQuantity,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationInDays => $composableBuilder(
      column: $table.durationInDays,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dosageInstructions => $composableBuilder(
      column: $table.dosageInstructions,
      builder: (column) => ColumnFilters(column));

  $$WasfatyPrescriptionsTableFilterComposer get prescriptionId {
    final $$WasfatyPrescriptionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.prescriptionId,
        referencedTable: $db.wasfatyPrescriptions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WasfatyPrescriptionsTableFilterComposer(
              $db: $db,
              $table: $db.wasfatyPrescriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$MedicationsTableFilterComposer get matchedMedicationId {
    final $$MedicationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.matchedMedicationId,
        referencedTable: $db.medications,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MedicationsTableFilterComposer(
              $db: $db,
              $table: $db.medications,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PrescribedItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $PrescribedItemsTable> {
  $$PrescribedItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rawDrugText => $composableBuilder(
      column: $table.rawDrugText, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get prescribedQuantity => $composableBuilder(
      column: $table.prescribedQuantity,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationInDays => $composableBuilder(
      column: $table.durationInDays,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dosageInstructions => $composableBuilder(
      column: $table.dosageInstructions,
      builder: (column) => ColumnOrderings(column));

  $$WasfatyPrescriptionsTableOrderingComposer get prescriptionId {
    final $$WasfatyPrescriptionsTableOrderingComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.prescriptionId,
            referencedTable: $db.wasfatyPrescriptions,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$WasfatyPrescriptionsTableOrderingComposer(
                  $db: $db,
                  $table: $db.wasfatyPrescriptions,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$MedicationsTableOrderingComposer get matchedMedicationId {
    final $$MedicationsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.matchedMedicationId,
        referencedTable: $db.medications,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MedicationsTableOrderingComposer(
              $db: $db,
              $table: $db.medications,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PrescribedItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PrescribedItemsTable> {
  $$PrescribedItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get rawDrugText => $composableBuilder(
      column: $table.rawDrugText, builder: (column) => column);

  GeneratedColumn<int> get prescribedQuantity => $composableBuilder(
      column: $table.prescribedQuantity, builder: (column) => column);

  GeneratedColumn<int> get durationInDays => $composableBuilder(
      column: $table.durationInDays, builder: (column) => column);

  GeneratedColumn<String> get dosageInstructions => $composableBuilder(
      column: $table.dosageInstructions, builder: (column) => column);

  $$WasfatyPrescriptionsTableAnnotationComposer get prescriptionId {
    final $$WasfatyPrescriptionsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.prescriptionId,
            referencedTable: $db.wasfatyPrescriptions,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$WasfatyPrescriptionsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.wasfatyPrescriptions,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$MedicationsTableAnnotationComposer get matchedMedicationId {
    final $$MedicationsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.matchedMedicationId,
        referencedTable: $db.medications,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MedicationsTableAnnotationComposer(
              $db: $db,
              $table: $db.medications,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PrescribedItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PrescribedItemsTable,
    PrescribedItemData,
    $$PrescribedItemsTableFilterComposer,
    $$PrescribedItemsTableOrderingComposer,
    $$PrescribedItemsTableAnnotationComposer,
    $$PrescribedItemsTableCreateCompanionBuilder,
    $$PrescribedItemsTableUpdateCompanionBuilder,
    (PrescribedItemData, $$PrescribedItemsTableReferences),
    PrescribedItemData,
    PrefetchHooks Function({bool prescriptionId, bool matchedMedicationId})> {
  $$PrescribedItemsTableTableManager(
      _$AppDatabase db, $PrescribedItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrescribedItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrescribedItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrescribedItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> prescriptionId = const Value.absent(),
            Value<String> rawDrugText = const Value.absent(),
            Value<int?> matchedMedicationId = const Value.absent(),
            Value<int> prescribedQuantity = const Value.absent(),
            Value<int?> durationInDays = const Value.absent(),
            Value<String?> dosageInstructions = const Value.absent(),
          }) =>
              PrescribedItemsCompanion(
            id: id,
            prescriptionId: prescriptionId,
            rawDrugText: rawDrugText,
            matchedMedicationId: matchedMedicationId,
            prescribedQuantity: prescribedQuantity,
            durationInDays: durationInDays,
            dosageInstructions: dosageInstructions,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int prescriptionId,
            required String rawDrugText,
            Value<int?> matchedMedicationId = const Value.absent(),
            Value<int> prescribedQuantity = const Value.absent(),
            Value<int?> durationInDays = const Value.absent(),
            Value<String?> dosageInstructions = const Value.absent(),
          }) =>
              PrescribedItemsCompanion.insert(
            id: id,
            prescriptionId: prescriptionId,
            rawDrugText: rawDrugText,
            matchedMedicationId: matchedMedicationId,
            prescribedQuantity: prescribedQuantity,
            durationInDays: durationInDays,
            dosageInstructions: dosageInstructions,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$PrescribedItemsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {prescriptionId = false, matchedMedicationId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (prescriptionId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.prescriptionId,
                    referencedTable: $$PrescribedItemsTableReferences
                        ._prescriptionIdTable(db),
                    referencedColumn: $$PrescribedItemsTableReferences
                        ._prescriptionIdTable(db)
                        .id,
                  ) as T;
                }
                if (matchedMedicationId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.matchedMedicationId,
                    referencedTable: $$PrescribedItemsTableReferences
                        ._matchedMedicationIdTable(db),
                    referencedColumn: $$PrescribedItemsTableReferences
                        ._matchedMedicationIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$PrescribedItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PrescribedItemsTable,
    PrescribedItemData,
    $$PrescribedItemsTableFilterComposer,
    $$PrescribedItemsTableOrderingComposer,
    $$PrescribedItemsTableAnnotationComposer,
    $$PrescribedItemsTableCreateCompanionBuilder,
    $$PrescribedItemsTableUpdateCompanionBuilder,
    (PrescribedItemData, $$PrescribedItemsTableReferences),
    PrescribedItemData,
    PrefetchHooks Function({bool prescriptionId, bool matchedMedicationId})>;
typedef $$PharmacyOrdersTableCreateCompanionBuilder = PharmacyOrdersCompanion
    Function({
  Value<int> id,
  required int prescriptionId,
  required String pharmacyProvider,
  Value<String?> orderReferenceNumber,
  Value<String> orderStatus,
  Value<double?> deliveryLatitude,
  Value<double?> deliveryLongitude,
  Value<String?> deliveryAddressText,
  Value<DateTime?> estimatedDeliveryTime,
  Value<String?> trackingUrl,
  Value<double> totalDeliveryFee,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});
typedef $$PharmacyOrdersTableUpdateCompanionBuilder = PharmacyOrdersCompanion
    Function({
  Value<int> id,
  Value<int> prescriptionId,
  Value<String> pharmacyProvider,
  Value<String?> orderReferenceNumber,
  Value<String> orderStatus,
  Value<double?> deliveryLatitude,
  Value<double?> deliveryLongitude,
  Value<String?> deliveryAddressText,
  Value<DateTime?> estimatedDeliveryTime,
  Value<String?> trackingUrl,
  Value<double> totalDeliveryFee,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$PharmacyOrdersTableReferences extends BaseReferences<
    _$AppDatabase, $PharmacyOrdersTable, PharmacyOrderData> {
  $$PharmacyOrdersTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $WasfatyPrescriptionsTable _prescriptionIdTable(_$AppDatabase db) =>
      db.wasfatyPrescriptions.createAlias($_aliasNameGenerator(
          db.pharmacyOrders.prescriptionId, db.wasfatyPrescriptions.id));

  $$WasfatyPrescriptionsTableProcessedTableManager get prescriptionId {
    final $_column = $_itemColumn<int>('prescription_id')!;

    final manager =
        $$WasfatyPrescriptionsTableTableManager($_db, $_db.wasfatyPrescriptions)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_prescriptionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$PharmacyOrdersTableFilterComposer
    extends Composer<_$AppDatabase, $PharmacyOrdersTable> {
  $$PharmacyOrdersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get pharmacyProvider => $composableBuilder(
      column: $table.pharmacyProvider,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get orderReferenceNumber => $composableBuilder(
      column: $table.orderReferenceNumber,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get orderStatus => $composableBuilder(
      column: $table.orderStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get deliveryLatitude => $composableBuilder(
      column: $table.deliveryLatitude,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get deliveryLongitude => $composableBuilder(
      column: $table.deliveryLongitude,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deliveryAddressText => $composableBuilder(
      column: $table.deliveryAddressText,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get estimatedDeliveryTime => $composableBuilder(
      column: $table.estimatedDeliveryTime,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get trackingUrl => $composableBuilder(
      column: $table.trackingUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalDeliveryFee => $composableBuilder(
      column: $table.totalDeliveryFee,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$WasfatyPrescriptionsTableFilterComposer get prescriptionId {
    final $$WasfatyPrescriptionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.prescriptionId,
        referencedTable: $db.wasfatyPrescriptions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WasfatyPrescriptionsTableFilterComposer(
              $db: $db,
              $table: $db.wasfatyPrescriptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PharmacyOrdersTableOrderingComposer
    extends Composer<_$AppDatabase, $PharmacyOrdersTable> {
  $$PharmacyOrdersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get pharmacyProvider => $composableBuilder(
      column: $table.pharmacyProvider,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get orderReferenceNumber => $composableBuilder(
      column: $table.orderReferenceNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get orderStatus => $composableBuilder(
      column: $table.orderStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get deliveryLatitude => $composableBuilder(
      column: $table.deliveryLatitude,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get deliveryLongitude => $composableBuilder(
      column: $table.deliveryLongitude,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deliveryAddressText => $composableBuilder(
      column: $table.deliveryAddressText,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get estimatedDeliveryTime => $composableBuilder(
      column: $table.estimatedDeliveryTime,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get trackingUrl => $composableBuilder(
      column: $table.trackingUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalDeliveryFee => $composableBuilder(
      column: $table.totalDeliveryFee,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$WasfatyPrescriptionsTableOrderingComposer get prescriptionId {
    final $$WasfatyPrescriptionsTableOrderingComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.prescriptionId,
            referencedTable: $db.wasfatyPrescriptions,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$WasfatyPrescriptionsTableOrderingComposer(
                  $db: $db,
                  $table: $db.wasfatyPrescriptions,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$PharmacyOrdersTableAnnotationComposer
    extends Composer<_$AppDatabase, $PharmacyOrdersTable> {
  $$PharmacyOrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get pharmacyProvider => $composableBuilder(
      column: $table.pharmacyProvider, builder: (column) => column);

  GeneratedColumn<String> get orderReferenceNumber => $composableBuilder(
      column: $table.orderReferenceNumber, builder: (column) => column);

  GeneratedColumn<String> get orderStatus => $composableBuilder(
      column: $table.orderStatus, builder: (column) => column);

  GeneratedColumn<double> get deliveryLatitude => $composableBuilder(
      column: $table.deliveryLatitude, builder: (column) => column);

  GeneratedColumn<double> get deliveryLongitude => $composableBuilder(
      column: $table.deliveryLongitude, builder: (column) => column);

  GeneratedColumn<String> get deliveryAddressText => $composableBuilder(
      column: $table.deliveryAddressText, builder: (column) => column);

  GeneratedColumn<DateTime> get estimatedDeliveryTime => $composableBuilder(
      column: $table.estimatedDeliveryTime, builder: (column) => column);

  GeneratedColumn<String> get trackingUrl => $composableBuilder(
      column: $table.trackingUrl, builder: (column) => column);

  GeneratedColumn<double> get totalDeliveryFee => $composableBuilder(
      column: $table.totalDeliveryFee, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$WasfatyPrescriptionsTableAnnotationComposer get prescriptionId {
    final $$WasfatyPrescriptionsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.prescriptionId,
            referencedTable: $db.wasfatyPrescriptions,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$WasfatyPrescriptionsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.wasfatyPrescriptions,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$PharmacyOrdersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PharmacyOrdersTable,
    PharmacyOrderData,
    $$PharmacyOrdersTableFilterComposer,
    $$PharmacyOrdersTableOrderingComposer,
    $$PharmacyOrdersTableAnnotationComposer,
    $$PharmacyOrdersTableCreateCompanionBuilder,
    $$PharmacyOrdersTableUpdateCompanionBuilder,
    (PharmacyOrderData, $$PharmacyOrdersTableReferences),
    PharmacyOrderData,
    PrefetchHooks Function({bool prescriptionId})> {
  $$PharmacyOrdersTableTableManager(
      _$AppDatabase db, $PharmacyOrdersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PharmacyOrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PharmacyOrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PharmacyOrdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> prescriptionId = const Value.absent(),
            Value<String> pharmacyProvider = const Value.absent(),
            Value<String?> orderReferenceNumber = const Value.absent(),
            Value<String> orderStatus = const Value.absent(),
            Value<double?> deliveryLatitude = const Value.absent(),
            Value<double?> deliveryLongitude = const Value.absent(),
            Value<String?> deliveryAddressText = const Value.absent(),
            Value<DateTime?> estimatedDeliveryTime = const Value.absent(),
            Value<String?> trackingUrl = const Value.absent(),
            Value<double> totalDeliveryFee = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              PharmacyOrdersCompanion(
            id: id,
            prescriptionId: prescriptionId,
            pharmacyProvider: pharmacyProvider,
            orderReferenceNumber: orderReferenceNumber,
            orderStatus: orderStatus,
            deliveryLatitude: deliveryLatitude,
            deliveryLongitude: deliveryLongitude,
            deliveryAddressText: deliveryAddressText,
            estimatedDeliveryTime: estimatedDeliveryTime,
            trackingUrl: trackingUrl,
            totalDeliveryFee: totalDeliveryFee,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int prescriptionId,
            required String pharmacyProvider,
            Value<String?> orderReferenceNumber = const Value.absent(),
            Value<String> orderStatus = const Value.absent(),
            Value<double?> deliveryLatitude = const Value.absent(),
            Value<double?> deliveryLongitude = const Value.absent(),
            Value<String?> deliveryAddressText = const Value.absent(),
            Value<DateTime?> estimatedDeliveryTime = const Value.absent(),
            Value<String?> trackingUrl = const Value.absent(),
            Value<double> totalDeliveryFee = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              PharmacyOrdersCompanion.insert(
            id: id,
            prescriptionId: prescriptionId,
            pharmacyProvider: pharmacyProvider,
            orderReferenceNumber: orderReferenceNumber,
            orderStatus: orderStatus,
            deliveryLatitude: deliveryLatitude,
            deliveryLongitude: deliveryLongitude,
            deliveryAddressText: deliveryAddressText,
            estimatedDeliveryTime: estimatedDeliveryTime,
            trackingUrl: trackingUrl,
            totalDeliveryFee: totalDeliveryFee,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$PharmacyOrdersTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({prescriptionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (prescriptionId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.prescriptionId,
                    referencedTable: $$PharmacyOrdersTableReferences
                        ._prescriptionIdTable(db),
                    referencedColumn: $$PharmacyOrdersTableReferences
                        ._prescriptionIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$PharmacyOrdersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PharmacyOrdersTable,
    PharmacyOrderData,
    $$PharmacyOrdersTableFilterComposer,
    $$PharmacyOrdersTableOrderingComposer,
    $$PharmacyOrdersTableAnnotationComposer,
    $$PharmacyOrdersTableCreateCompanionBuilder,
    $$PharmacyOrdersTableUpdateCompanionBuilder,
    (PharmacyOrderData, $$PharmacyOrdersTableReferences),
    PharmacyOrderData,
    PrefetchHooks Function({bool prescriptionId})>;
typedef $$HealthRemindersConfigTableCreateCompanionBuilder
    = HealthRemindersConfigCompanion Function({
  Value<int> id,
  required String reminderType,
  required String solarTriggerEvent,
  Value<int> offsetMinutes,
  Value<int> targetDurationMinutes,
  Value<bool> isEnabled,
  Value<String?> customMessage,
});
typedef $$HealthRemindersConfigTableUpdateCompanionBuilder
    = HealthRemindersConfigCompanion Function({
  Value<int> id,
  Value<String> reminderType,
  Value<String> solarTriggerEvent,
  Value<int> offsetMinutes,
  Value<int> targetDurationMinutes,
  Value<bool> isEnabled,
  Value<String?> customMessage,
});

class $$HealthRemindersConfigTableFilterComposer
    extends Composer<_$AppDatabase, $HealthRemindersConfigTable> {
  $$HealthRemindersConfigTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reminderType => $composableBuilder(
      column: $table.reminderType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get solarTriggerEvent => $composableBuilder(
      column: $table.solarTriggerEvent,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get offsetMinutes => $composableBuilder(
      column: $table.offsetMinutes, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get targetDurationMinutes => $composableBuilder(
      column: $table.targetDurationMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isEnabled => $composableBuilder(
      column: $table.isEnabled, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customMessage => $composableBuilder(
      column: $table.customMessage, builder: (column) => ColumnFilters(column));
}

class $$HealthRemindersConfigTableOrderingComposer
    extends Composer<_$AppDatabase, $HealthRemindersConfigTable> {
  $$HealthRemindersConfigTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reminderType => $composableBuilder(
      column: $table.reminderType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get solarTriggerEvent => $composableBuilder(
      column: $table.solarTriggerEvent,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get offsetMinutes => $composableBuilder(
      column: $table.offsetMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get targetDurationMinutes => $composableBuilder(
      column: $table.targetDurationMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
      column: $table.isEnabled, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customMessage => $composableBuilder(
      column: $table.customMessage,
      builder: (column) => ColumnOrderings(column));
}

class $$HealthRemindersConfigTableAnnotationComposer
    extends Composer<_$AppDatabase, $HealthRemindersConfigTable> {
  $$HealthRemindersConfigTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get reminderType => $composableBuilder(
      column: $table.reminderType, builder: (column) => column);

  GeneratedColumn<String> get solarTriggerEvent => $composableBuilder(
      column: $table.solarTriggerEvent, builder: (column) => column);

  GeneratedColumn<int> get offsetMinutes => $composableBuilder(
      column: $table.offsetMinutes, builder: (column) => column);

  GeneratedColumn<int> get targetDurationMinutes => $composableBuilder(
      column: $table.targetDurationMinutes, builder: (column) => column);

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  GeneratedColumn<String> get customMessage => $composableBuilder(
      column: $table.customMessage, builder: (column) => column);
}

class $$HealthRemindersConfigTableTableManager extends RootTableManager<
    _$AppDatabase,
    $HealthRemindersConfigTable,
    HealthReminderConfigData,
    $$HealthRemindersConfigTableFilterComposer,
    $$HealthRemindersConfigTableOrderingComposer,
    $$HealthRemindersConfigTableAnnotationComposer,
    $$HealthRemindersConfigTableCreateCompanionBuilder,
    $$HealthRemindersConfigTableUpdateCompanionBuilder,
    (
      HealthReminderConfigData,
      BaseReferences<_$AppDatabase, $HealthRemindersConfigTable,
          HealthReminderConfigData>
    ),
    HealthReminderConfigData,
    PrefetchHooks Function()> {
  $$HealthRemindersConfigTableTableManager(
      _$AppDatabase db, $HealthRemindersConfigTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthRemindersConfigTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$HealthRemindersConfigTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HealthRemindersConfigTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> reminderType = const Value.absent(),
            Value<String> solarTriggerEvent = const Value.absent(),
            Value<int> offsetMinutes = const Value.absent(),
            Value<int> targetDurationMinutes = const Value.absent(),
            Value<bool> isEnabled = const Value.absent(),
            Value<String?> customMessage = const Value.absent(),
          }) =>
              HealthRemindersConfigCompanion(
            id: id,
            reminderType: reminderType,
            solarTriggerEvent: solarTriggerEvent,
            offsetMinutes: offsetMinutes,
            targetDurationMinutes: targetDurationMinutes,
            isEnabled: isEnabled,
            customMessage: customMessage,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String reminderType,
            required String solarTriggerEvent,
            Value<int> offsetMinutes = const Value.absent(),
            Value<int> targetDurationMinutes = const Value.absent(),
            Value<bool> isEnabled = const Value.absent(),
            Value<String?> customMessage = const Value.absent(),
          }) =>
              HealthRemindersConfigCompanion.insert(
            id: id,
            reminderType: reminderType,
            solarTriggerEvent: solarTriggerEvent,
            offsetMinutes: offsetMinutes,
            targetDurationMinutes: targetDurationMinutes,
            isEnabled: isEnabled,
            customMessage: customMessage,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$HealthRemindersConfigTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $HealthRemindersConfigTable,
        HealthReminderConfigData,
        $$HealthRemindersConfigTableFilterComposer,
        $$HealthRemindersConfigTableOrderingComposer,
        $$HealthRemindersConfigTableAnnotationComposer,
        $$HealthRemindersConfigTableCreateCompanionBuilder,
        $$HealthRemindersConfigTableUpdateCompanionBuilder,
        (
          HealthReminderConfigData,
          BaseReferences<_$AppDatabase, $HealthRemindersConfigTable,
              HealthReminderConfigData>
        ),
        HealthReminderConfigData,
        PrefetchHooks Function()>;
typedef $$CircadianActivityLogsTableCreateCompanionBuilder
    = CircadianActivityLogsCompanion Function({
  Value<int> id,
  required DateTime logDate,
  Value<int> totalSteps,
  Value<double> distanceMeters,
  Value<int> morningSunWalkMinutes,
  Value<int> eveningWalkMinutes,
  Value<int> targetSteps,
  Value<bool> goalCompleted,
  Value<String> syncedSource,
  Value<DateTime> updatedAt,
});
typedef $$CircadianActivityLogsTableUpdateCompanionBuilder
    = CircadianActivityLogsCompanion Function({
  Value<int> id,
  Value<DateTime> logDate,
  Value<int> totalSteps,
  Value<double> distanceMeters,
  Value<int> morningSunWalkMinutes,
  Value<int> eveningWalkMinutes,
  Value<int> targetSteps,
  Value<bool> goalCompleted,
  Value<String> syncedSource,
  Value<DateTime> updatedAt,
});

class $$CircadianActivityLogsTableFilterComposer
    extends Composer<_$AppDatabase, $CircadianActivityLogsTable> {
  $$CircadianActivityLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get logDate => $composableBuilder(
      column: $table.logDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalSteps => $composableBuilder(
      column: $table.totalSteps, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get distanceMeters => $composableBuilder(
      column: $table.distanceMeters,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get morningSunWalkMinutes => $composableBuilder(
      column: $table.morningSunWalkMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get eveningWalkMinutes => $composableBuilder(
      column: $table.eveningWalkMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get targetSteps => $composableBuilder(
      column: $table.targetSteps, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get goalCompleted => $composableBuilder(
      column: $table.goalCompleted, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncedSource => $composableBuilder(
      column: $table.syncedSource, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$CircadianActivityLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $CircadianActivityLogsTable> {
  $$CircadianActivityLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get logDate => $composableBuilder(
      column: $table.logDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalSteps => $composableBuilder(
      column: $table.totalSteps, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get distanceMeters => $composableBuilder(
      column: $table.distanceMeters,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get morningSunWalkMinutes => $composableBuilder(
      column: $table.morningSunWalkMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get eveningWalkMinutes => $composableBuilder(
      column: $table.eveningWalkMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get targetSteps => $composableBuilder(
      column: $table.targetSteps, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get goalCompleted => $composableBuilder(
      column: $table.goalCompleted,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncedSource => $composableBuilder(
      column: $table.syncedSource,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$CircadianActivityLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CircadianActivityLogsTable> {
  $$CircadianActivityLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get logDate =>
      $composableBuilder(column: $table.logDate, builder: (column) => column);

  GeneratedColumn<int> get totalSteps => $composableBuilder(
      column: $table.totalSteps, builder: (column) => column);

  GeneratedColumn<double> get distanceMeters => $composableBuilder(
      column: $table.distanceMeters, builder: (column) => column);

  GeneratedColumn<int> get morningSunWalkMinutes => $composableBuilder(
      column: $table.morningSunWalkMinutes, builder: (column) => column);

  GeneratedColumn<int> get eveningWalkMinutes => $composableBuilder(
      column: $table.eveningWalkMinutes, builder: (column) => column);

  GeneratedColumn<int> get targetSteps => $composableBuilder(
      column: $table.targetSteps, builder: (column) => column);

  GeneratedColumn<bool> get goalCompleted => $composableBuilder(
      column: $table.goalCompleted, builder: (column) => column);

  GeneratedColumn<String> get syncedSource => $composableBuilder(
      column: $table.syncedSource, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CircadianActivityLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CircadianActivityLogsTable,
    CircadianActivityLogData,
    $$CircadianActivityLogsTableFilterComposer,
    $$CircadianActivityLogsTableOrderingComposer,
    $$CircadianActivityLogsTableAnnotationComposer,
    $$CircadianActivityLogsTableCreateCompanionBuilder,
    $$CircadianActivityLogsTableUpdateCompanionBuilder,
    (
      CircadianActivityLogData,
      BaseReferences<_$AppDatabase, $CircadianActivityLogsTable,
          CircadianActivityLogData>
    ),
    CircadianActivityLogData,
    PrefetchHooks Function()> {
  $$CircadianActivityLogsTableTableManager(
      _$AppDatabase db, $CircadianActivityLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CircadianActivityLogsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$CircadianActivityLogsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CircadianActivityLogsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> logDate = const Value.absent(),
            Value<int> totalSteps = const Value.absent(),
            Value<double> distanceMeters = const Value.absent(),
            Value<int> morningSunWalkMinutes = const Value.absent(),
            Value<int> eveningWalkMinutes = const Value.absent(),
            Value<int> targetSteps = const Value.absent(),
            Value<bool> goalCompleted = const Value.absent(),
            Value<String> syncedSource = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              CircadianActivityLogsCompanion(
            id: id,
            logDate: logDate,
            totalSteps: totalSteps,
            distanceMeters: distanceMeters,
            morningSunWalkMinutes: morningSunWalkMinutes,
            eveningWalkMinutes: eveningWalkMinutes,
            targetSteps: targetSteps,
            goalCompleted: goalCompleted,
            syncedSource: syncedSource,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime logDate,
            Value<int> totalSteps = const Value.absent(),
            Value<double> distanceMeters = const Value.absent(),
            Value<int> morningSunWalkMinutes = const Value.absent(),
            Value<int> eveningWalkMinutes = const Value.absent(),
            Value<int> targetSteps = const Value.absent(),
            Value<bool> goalCompleted = const Value.absent(),
            Value<String> syncedSource = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              CircadianActivityLogsCompanion.insert(
            id: id,
            logDate: logDate,
            totalSteps: totalSteps,
            distanceMeters: distanceMeters,
            morningSunWalkMinutes: morningSunWalkMinutes,
            eveningWalkMinutes: eveningWalkMinutes,
            targetSteps: targetSteps,
            goalCompleted: goalCompleted,
            syncedSource: syncedSource,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CircadianActivityLogsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $CircadianActivityLogsTable,
        CircadianActivityLogData,
        $$CircadianActivityLogsTableFilterComposer,
        $$CircadianActivityLogsTableOrderingComposer,
        $$CircadianActivityLogsTableAnnotationComposer,
        $$CircadianActivityLogsTableCreateCompanionBuilder,
        $$CircadianActivityLogsTableUpdateCompanionBuilder,
        (
          CircadianActivityLogData,
          BaseReferences<_$AppDatabase, $CircadianActivityLogsTable,
              CircadianActivityLogData>
        ),
        CircadianActivityLogData,
        PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UserLocationsTableTableManager get userLocations =>
      $$UserLocationsTableTableManager(_db, _db.userLocations);
  $$PrayerTimesCacheTableTableManager get prayerTimesCache =>
      $$PrayerTimesCacheTableTableManager(_db, _db.prayerTimesCache);
  $$HijriCalendarDaysTableTableManager get hijriCalendarDays =>
      $$HijriCalendarDaysTableTableManager(_db, _db.hijriCalendarDays);
  $$IslamicEventsTableTableManager get islamicEvents =>
      $$IslamicEventsTableTableManager(_db, _db.islamicEvents);
  $$UserFastingLogsTableTableManager get userFastingLogs =>
      $$UserFastingLogsTableTableManager(_db, _db.userFastingLogs);
  $$MedicationsTableTableManager get medications =>
      $$MedicationsTableTableManager(_db, _db.medications);
  $$MedicationSchedulesTableTableManager get medicationSchedules =>
      $$MedicationSchedulesTableTableManager(_db, _db.medicationSchedules);
  $$DoseLogsTableTableManager get doseLogs =>
      $$DoseLogsTableTableManager(_db, _db.doseLogs);
  $$WasfatyPrescriptionsTableTableManager get wasfatyPrescriptions =>
      $$WasfatyPrescriptionsTableTableManager(_db, _db.wasfatyPrescriptions);
  $$PrescribedItemsTableTableManager get prescribedItems =>
      $$PrescribedItemsTableTableManager(_db, _db.prescribedItems);
  $$PharmacyOrdersTableTableManager get pharmacyOrders =>
      $$PharmacyOrdersTableTableManager(_db, _db.pharmacyOrders);
  $$HealthRemindersConfigTableTableManager get healthRemindersConfig =>
      $$HealthRemindersConfigTableTableManager(_db, _db.healthRemindersConfig);
  $$CircadianActivityLogsTableTableManager get circadianActivityLogs =>
      $$CircadianActivityLogsTableTableManager(_db, _db.circadianActivityLogs);
}
