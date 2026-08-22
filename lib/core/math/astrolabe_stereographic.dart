import 'dart:math' as math;

class Point2D {
  final double x;
  final double y;
  const Point2D(this.x, this.y);
}

class CircleArc {
  final Point2D center;
  final double radius;
  const CircleArc(this.center, this.radius);
}

/// Core Stereographic Projection Engine for Astrolabe OS
/// 
/// Projects celestial sphere horizontal coordinates (Altitude h, Azimuth A)
/// and climate plate curves (Almucantars, Azimuth arcs) onto a 2D planar projection at observer latitude phi.
class AstrolabeStereographicEngine {
  final double observerLatitudeRad;
  final double plateRadius;

  AstrolabeStereographicEngine({
    required double latitudeDegrees,
    this.plateRadius = 1.0,
  }) : observerLatitudeRad = latitudeDegrees * math.pi / 180.0;

  /// Stereographic projection of a celestial point with altitude (h) and azimuth (A)
  /// h: altitude in degrees [-90 to 90]
  /// A: azimuth in degrees [0 to 360], measured clockwise from North
  Point2D projectHorizontalToPlanar(double altitudeDeg, double azimuthDeg) {
    final h = altitudeDeg * math.pi / 180.0;
    final A = azimuthDeg * math.pi / 180.0;

    // Radius of stereographic projection from zenith/pole
    final r = plateRadius * math.tan((math.pi / 4.0) - (h / 2.0));

    // Convert polar (r, A) to Cartesian (x, y)
    final x = r * math.sin(A);
    final y = -r * math.cos(A);

    return Point2D(x, y);
  }

  /// Calculates the Almucantar circle (circle of constant altitude h) for latitude phi
  /// Returns the circle center (on meridian y-axis) and radius
  CircleArc calculateAlmucantar(double altitudeDeg) {
    final h = altitudeDeg * math.pi / 180.0;
    final phi = observerLatitudeRad;

    final denom = math.sin(phi) + math.sin(h);
    if (denom.abs() < 1e-7) {
      return CircleArc(const Point2D(0, 0), double.infinity);
    }

    final yCenter = plateRadius * (math.cos(phi) / denom);
    final radius = plateRadius * (math.cos(h) / denom);

    return CircleArc(Point2D(0, yCenter), radius);
  }

  /// Calculates the Azimuth Arc circle passing through zenith & nadir for azimuth A
  CircleArc calculateAzimuthCircle(double azimuthDeg) {
    final A = azimuthDeg * math.pi / 180.0;
    final phi = observerLatitudeRad;

    final cosPhi = math.cos(phi);
    if (cosPhi.abs() < 1e-7) {
      return CircleArc(const Point2D(0, 0), double.infinity);
    }

    final xCenter = plateRadius * (math.tan(A) / cosPhi);
    final yCenter = -plateRadius * math.tan(phi);
    final radius = plateRadius * (1.0 / (cosPhi * math.cos(A).abs()));

    return CircleArc(Point2D(xCenter, yCenter), radius);
  }

  /// Rotates the Rete (Zodiac ring & fixed star pointers) given Local Sidereal Time (LST in hours)
  Point2D rotateReteStar(double starRightAscensionHours, double starDeclinationDeg, double lstHours) {
    final raRad = starRightAscensionHours * 15.0 * math.pi / 180.0;
    final decRad = starDeclinationDeg * math.pi / 180.0;
    final lstRad = lstHours * 15.0 * math.pi / 180.0;

    // Hour angle of the star H = LST - RA
    final H = lstRad - raRad;

    // Stereographic projection of declination circle from South Pole
    final r = plateRadius * math.tan((math.pi / 4.0) - (decRad / 2.0));

    final x = r * math.sin(H);
    final y = -r * math.cos(H);

    return Point2D(x, y);
  }
}
