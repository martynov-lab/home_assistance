import 'package:flutter/widgets.dart';

/// 4pt spacing scale for padding, gaps and margins.
abstract final class AppSpacing {
  static const double s1 = 4;
  static const double s2 = 8;
  static const double s3 = 12;
  static const double s4 = 16;
  static const double s5 = 20;
  static const double s6 = 24;
  static const double s8 = 32;
  static const double s10 = 40;
  static const double s12 = 48;
}

/// Corner radii: raw values plus ready-made [BorderRadius] constants.
abstract final class AppRadii {
  static const double sm = 10;
  static const double md = 14;
  static const double lg = 18;
  static const double xl = 24;
  static const double pill = 999;

  static const BorderRadius rSm = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius rMd = BorderRadius.all(Radius.circular(md));
  static const BorderRadius rLg = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius rXl = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius rPill = BorderRadius.all(Radius.circular(pill));
}

/// Layout breakpoints and the content width limit.
abstract final class AppBreakpoints {
  static const double tablet = 600;

  /// Maximum content width on wide screens.
  static const double maxContent = 760;
}

/// Sizes of controls, icons and chart elements.
abstract final class AppSizes {
  static const double iconSm = 16;
  static const double iconMd = 20;
  static const double iconLg = 24;

  static const double borderThin = 1;
  static const double borderThick = 2;

  /// Colored badge behind a metric icon.
  static const double metricBadge = 36;

  /// Status dot in chips.
  static const double dot = 8;

  /// CO2 gauge diameter and ring thickness.
  static const double gauge = 168;
  static const double gaugeStroke = 14;

  /// Heights of the tile sparkline and the main chart.
  static const double sparkline = 36;
  static const double chart = 260;

  /// Chart line thickness and reserved axis label space.
  static const double chartLine = 2.5;
  static const double chartAxisLeft = 44;
  static const double chartAxisBottom = 28;

  /// Minimum metric tile height.
  static const double tileMinHeight = 132;
}

/// Opacities for chart fills and disabled states.
abstract final class AppOpacities {
  static const double disabled = 0.45;
  static const double badge = 0.14;
  static const double chartFillTop = 0.28;
  static const double chartGrid = 0.6;
}
