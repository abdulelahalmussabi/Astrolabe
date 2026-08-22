import 'dart:math' as math;

enum AsrJuristicMethod { standard, hanafi }

class PrayerTimesResult {
  final DateTime fajr;
  final DateTime sunrise;
  final DateTime dhuhr;
  final DateTime asr;
  final DateTime maghrib;
  final DateTime isha;
  final DateTime midnight;
  final DateTime lastThirdOfNight;
  final DateTime eidIshraq;

  PrayerTimesResult({
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
    required this.midnight,
    required this.lastThirdOfNight,
    required this.eidIshraq,
  });
}

/// Astronomical & Islamic Worship Schedule Engine
/// 
/// Calculates exact prayer times, solar elevation, equation of time,
/// shadow ratios for Asr, midnight / last-third segments, and Ramadan / Eid schedules.
class AstronomicalPrayerEngine {
  /// Julian Date calculation from DateTime (UTC)
  static double getJulianDate(DateTime utc) {
    int year = utc.year;
    int month = utc.month;
    final double day = utc.day + (utc.hour + (utc.minute + utc.second / 60.0) / 60.0) / 24.0;

    if (month <= 2) {
      year -= 1;
      month += 12;
    }

    final A = (year / 100).floor();
    final B = 2 - A + (A / 4).floor();

    return (365.25 * (year + 4716)).floor() + (30.6001 * (month + 1)).floor() + day + B - 1524.5;
  }

  /// Solar position (Declination & Equation of Time in minutes)
  static Map<String, double> getSunCoordinates(double julianDate) {
    final D = julianDate - 2451545.0;
    final g = (357.529 + 0.98560028 * D) % 360.0;
    final q = (280.459 + 0.98564736 * D) % 360.0;
    final L = (q + 1.915 * math.sin(g * math.pi / 180.0) + 0.020 * math.sin(2 * g * math.pi / 180.0)) % 360.0;

    final e = 23.439 - 0.00000036 * D;
    final sinL = math.sin(L * math.pi / 180.0);
    final cosE = math.cos(e * math.pi / 180.0);

    final declinationRad = math.asin(math.sin(e * math.pi / 180.0) * sinL);
    
    // Right ascension
    double ra = math.atan2(cosE * sinL, math.cos(L * math.pi / 180.0)) * 180.0 / math.pi;
    ra = (ra / 15.0) % 24.0;
    if (ra < 0) ra += 24.0;

    final eqOfTimeMinutes = (q / 15.0 - ra) * 60.0;

    return {
      'declination': declinationRad * 180.0 / math.pi,
      'equationOfTime': eqOfTimeMinutes,
    };
  }

  /// Computes Hour Angle (H) for a given sun altitude angle (alpha)
  static double computeHourAngle(double alphaDeg, double latDeg, double decDeg) {
    final lat = latDeg * math.pi / 180.0;
    final dec = decDeg * math.pi / 180.0;
    final alpha = alphaDeg * math.pi / 180.0;

    final cosH = (math.sin(alpha) - math.sin(lat) * math.sin(dec)) / (math.cos(lat) * math.cos(dec));

    if (cosH > 1.0) return 0.0; // Sun never reaches this altitude
    if (cosH < -1.0) return 180.0; // Sun always above this altitude

    return math.acos(cosH) * 180.0 / math.pi;
  }

  /// Calculates current Sun Altitude and Azimuth for observer position & time
  static Map<String, double> getCurrentSunPosition({
    required DateTime dateTimeUtc,
    required double latitude,
    required double longitude,
  }) {
    final jd = getJulianDate(dateTimeUtc);
    final sun = getSunCoordinates(jd);
    final dec = sun['declination']! * math.pi / 180.0;
    final eot = sun['equationOfTime']!;

    // Greenwich Sidereal Time in hours
    final D = jd - 2451545.0;
    final gstHours = (18.697374558 + 24.06570982441908 * D) % 24.0;
    final lstHours = (gstHours + longitude / 15.0) % 24.0;

    // Hour angle H
    final lstRad = lstHours * 15.0 * math.pi / 180.0;
    final raRad = ((gstHours - eot / 60.0) % 24.0) * 15.0 * math.pi / 180.0;
    final H = lstRad - raRad;

    final latRad = latitude * math.pi / 180.0;

    // Altitude (h)
    final sinH = math.sin(latRad) * math.sin(dec) + math.cos(latRad) * math.cos(dec) * math.cos(H);
    final altitudeRad = math.asin(sinH);
    final altitudeDeg = altitudeRad * 180.0 / math.pi;

    // Azimuth (A)
    final cosA = (math.sin(dec) - math.sin(latRad) * math.sin(altitudeRad)) / (math.cos(latRad) * math.cos(altitudeRad));
    var azimuthDeg = math.acos(cosA.clamp(-1.0, 1.0)) * 180.0 / math.pi;
    if (math.sin(H) > 0) {
      azimuthDeg = 360.0 - azimuthDeg;
    }

    return {
      'altitude': altitudeDeg,
      'azimuth': azimuthDeg,
    };
  }

  /// Calculates complete Prayer Schedule for observer coordinates
  static PrayerTimesResult calculatePrayerTimes({
    required DateTime dateUtc,
    required double latitude,
    required double longitude,
    required double timeZoneOffsetHours,
    AsrJuristicMethod asrMethod = AsrJuristicMethod.standard,
    double fajrAngle = 18.5, // Umm al-Qura parameter
    double ishaAngle = 19.0,
    bool isRamadan = false,
  }) {
    final jd = getJulianDate(DateTime.utc(dateUtc.year, dateUtc.month, dateUtc.day, 12, 0));
    final sun = getSunCoordinates(jd);
    final dec = sun['declination']!;
    final eot = sun['equationOfTime']!;

    // Solar Transit (Dhuhr) in local hours
    final dhuhrLocalHours = 12.0 + timeZoneOffsetHours - (longitude / 15.0) - (eot / 60.0);

    // Fajr (Angle: -fajrAngle)
    final hFajr = computeHourAngle(-fajrAngle, latitude, dec) / 15.0;
    final fajrHours = dhuhrLocalHours - hFajr;

    // Sunrise (Angle: -0.833 degrees for atmospheric refraction)
    final hSunrise = computeHourAngle(-0.833, latitude, dec) / 15.0;
    final sunriseHours = dhuhrLocalHours - hSunrise;

    // Sunset / Maghrib (Angle: -0.833 degrees)
    final sunsetHours = dhuhrLocalHours + hSunrise;

    // Asr calculation via shadow factor t (Standard t=1, Hanafi t=2)
    final shadowFactor = (asrMethod == AsrJuristicMethod.hanafi) ? 2.0 : 1.0;
    final latDecDiffRad = (latitude - dec).abs() * math.pi / 180.0;
    final asrAltRad = math.atan(1.0 / (shadowFactor + math.tan(latDecDiffRad)));
    final asrAltDeg = asrAltRad * 180.0 / math.pi;
    final hAsr = computeHourAngle(asrAltDeg, latitude, dec) / 15.0;
    final asrHours = dhuhrLocalHours + hAsr;

    // Isha calculation (Umm al-Qura: 90 mins after Maghrib, 120 mins in Ramadan)
    final double ishaHours;
    if (isRamadan) {
      ishaHours = sunsetHours + 2.0; // 120 minutes
    } else {
      ishaHours = sunsetHours + 1.5; // 90 minutes
    }

    // Eid & Ishraq (Sun elevation +3.5 degrees)
    final hEid = computeHourAngle(3.5, latitude, dec) / 15.0;
    final eidHours = dhuhrLocalHours - hEid;

    // Convert decimal hours to DateTime
    DateTime hoursToDateTime(double hours) {
      final base = DateTime.utc(dateUtc.year, dateUtc.month, dateUtc.day);
      final totalSeconds = (hours * 3600).round();
      return base.add(Duration(seconds: totalSeconds)).subtract(Duration(minutes: (timeZoneOffsetHours * 60).round()));
    }

    final fajrTime = hoursToDateTime(fajrHours);
    final sunriseTime = hoursToDateTime(sunriseHours);
    final dhuhrTime = hoursToDateTime(dhuhrLocalHours);
    final asrTime = hoursToDateTime(asrHours);
    final maghribTime = hoursToDateTime(sunsetHours);
    final ishaTime = hoursToDateTime(ishaHours);
    final eidTime = hoursToDateTime(eidHours);

    // Midnight & Last Third calculation (Duration between Sunset and Next Fajr)
    final nextFajrTime = fajrTime.add(const Duration(hours: 24));
    final nightDuration = nextFajrTime.difference(maghribTime);

    final midnightTime = maghribTime.add(Duration(seconds: nightDuration.inSeconds ~/ 2));
    final lastThirdTime = maghribTime.add(Duration(seconds: (nightDuration.inSeconds * 2) ~/ 3));

    return PrayerTimesResult(
      fajr: fajrTime,
      sunrise: sunriseTime,
      dhuhr: dhuhrTime,
      asr: asrTime,
      maghrib: maghribTime,
      isha: ishaTime,
      midnight: midnightTime,
      lastThirdOfNight: lastThirdTime,
      eidIshraq: eidTime,
    );
  }
}
