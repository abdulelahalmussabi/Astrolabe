class AstrolabeStar {
  final String arabicName;
  final String englishName;
  final double rightAscensionHours; // المطلع المستقيم بالساعات (0 - 24h)
  final double declinationDeg;       // الميل الاستوائي بالدرجات (-90 إلى +90)
  final double magnitude;            // القدر الظاهري للمعان

  const AstrolabeStar({
    required this.arabicName,
    required this.englishName,
    required this.rightAscensionHours,
    required this.declinationDeg,
    required this.magnitude,
  });
}

class CelestialCatalog {
  // أشهر النجوم المنقوشة تاريخياً على شبكة الإسطرلاب العربي
  static const List<AstrolabeStar> historicStars = [
    AstrolabeStar(
      arabicName: 'النسر الواقع',
      englishName: 'Vega',
      rightAscensionHours: 18.615,
      declinationDeg: 38.78,
      magnitude: 0.03,
    ),
    AstrolabeStar(
      arabicName: 'الشعرى اليمانية',
      englishName: 'Sirius',
      rightAscensionHours: 6.752,
      declinationDeg: -16.71,
      magnitude: -1.46,
    ),
    AstrolabeStar(
      arabicName: 'السماك الرامح',
      englishName: 'Arcturus',
      rightAscensionHours: 14.261,
      declinationDeg: 19.18,
      magnitude: -0.05,
    ),
    AstrolabeStar(
      arabicName: 'الدبران',
      englishName: 'Aldebaran',
      rightAscensionHours: 4.598,
      declinationDeg: 16.51,
      magnitude: 0.85,
    ),
    AstrolabeStar(
      arabicName: 'النسر الطائر',
      englishName: 'Altair',
      rightAscensionHours: 19.846,
      declinationDeg: 8.87,
      magnitude: 0.77,
    ),
    AstrolabeStar(
      arabicName: 'منكب الجوزاء',
      englishName: 'Betelgeuse',
      rightAscensionHours: 5.919,
      declinationDeg: 7.41,
      magnitude: 0.50,
    ),
  ];
}
