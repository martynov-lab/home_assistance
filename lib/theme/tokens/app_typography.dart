import 'package:flutter/widgets.dart';

/// Type scale; color is set at the call site.
abstract final class AppText {
  static const String display = 'Sora';
  static const String textFamily = 'PlusJakartaSans';

  /// Large reading on the CO2 gauge.
  static const TextStyle metricHero = TextStyle(
    fontFamily: display,
    fontSize: 44,
    height: 1,
    fontWeight: FontWeight.w700,
    letterSpacing: -1.4,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  /// Reading on a metric tile.
  static const TextStyle metric = TextStyle(
    fontFamily: display,
    fontSize: 28,
    height: 1.1,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.6,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const TextStyle h1 = TextStyle(
    fontFamily: display,
    fontSize: 28,
    height: 1.15,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.6,
  );

  static const TextStyle h2 = TextStyle(
    fontFamily: display,
    fontSize: 20,
    height: 1.2,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
  );

  static const TextStyle title = TextStyle(
    fontFamily: textFamily,
    fontSize: 16,
    height: 1.3,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle body = TextStyle(
    fontFamily: textFamily,
    fontSize: 15,
    height: 1.5,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle label = TextStyle(
    fontFamily: textFamily,
    fontSize: 13,
    height: 1.4,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: textFamily,
    fontSize: 12,
    height: 1.4,
    fontWeight: FontWeight.w500,
  );
}
