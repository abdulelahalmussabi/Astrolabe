import 'dart:async';
import 'package:flutter_compass/flutter_compass.dart';

extension CompassThrottling on Stream<CompassEvent> {
  /// ترشيح التحديثات بحيث لا تنبعث إلا إذا تغيرت الزاوية بمقدار يتجاوز العتبة المحددة (Angular Deadband Filter)
  Stream<double> filterAngularJitter({double thresholdDegrees = 0.75}) {
    double? lastEmittedHeading;

    return transform(
      StreamTransformer<CompassEvent, double>.fromHandlers(
        handleData: (event, sink) {
          final currentHeading = event.heading;
          if (currentHeading == null) return;

          if (lastEmittedHeading == null) {
            lastEmittedHeading = currentHeading;
            sink.add(currentHeading);
            return;
          }

          // حساب الفرق الزاوي مع معالجة نقطة الانتقال (360° -> 0°)
          double diff = (currentHeading - lastEmittedHeading!).abs();
          if (diff > 180.0) diff = 360.0 - diff;

          if (diff >= thresholdDegrees) {
            lastEmittedHeading = currentHeading;
            sink.add(currentHeading);
          }
        },
      ),
    );
  }
}
