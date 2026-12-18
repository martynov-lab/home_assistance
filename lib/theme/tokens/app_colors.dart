import 'package:flutter/material.dart';

/// App color tokens; widgets read them through `context.colors`.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.primary,
    required this.primarySoft,
    required this.primaryOn,
    required this.success,
    required this.successSoft,
    required this.warning,
    required this.warningSoft,
    required this.danger,
    required this.dangerSoft,
    required this.bg,
    required this.surface,
    required this.surface2,
    required this.border,
    required this.borderStrong,
    required this.text,
    required this.text2,
    required this.text3,
    required this.temperature,
    required this.humidity,
    required this.pressure,
    required this.co2,
  });

  // Brand
  final Color primary;
  final Color primarySoft;
  final Color primaryOn;

  // Semantic, also used for CO2 levels
  final Color success;
  final Color successSoft;
  final Color warning;
  final Color warningSoft;
  final Color danger;
  final Color dangerSoft;

  // Surfaces
  final Color bg;
  final Color surface;
  final Color surface2;

  // Borders
  final Color border;
  final Color borderStrong;

  // Text
  final Color text;
  final Color text2;
  final Color text3;

  // Metric accents for tiles and charts
  final Color temperature;
  final Color humidity;
  final Color pressure;
  final Color co2;

  static const AppColors light = AppColors(
    primary: Color(0xFF0F9F95),
    primarySoft: Color(0xFFDDF4F1),
    primaryOn: Color(0xFFFFFFFF),
    success: Color(0xFF16A34A),
    successSoft: Color(0xFFDCF5E4),
    warning: Color(0xFFE08A00),
    warningSoft: Color(0xFFFDEFD5),
    danger: Color(0xFFE11D48),
    dangerSoft: Color(0xFFFDE1E7),
    bg: Color(0xFFF3F6F8),
    surface: Color(0xFFFFFFFF),
    surface2: Color(0xFFF7FAFB),
    border: Color(0xFFE3E9EE),
    borderStrong: Color(0xFFCBD5DD),
    text: Color(0xFF0F1B24),
    text2: Color(0xFF51616E),
    text3: Color(0xFF8A99A6),
    temperature: Color(0xFFF97316),
    humidity: Color(0xFF3B82F6),
    pressure: Color(0xFF8B5CF6),
    co2: Color(0xFF0F9F95),
  );

  static const AppColors dark = AppColors(
    primary: Color(0xFF2DD4BF),
    primarySoft: Color(0xFF123A37),
    primaryOn: Color(0xFF04201D),
    success: Color(0xFF34D399),
    successSoft: Color(0xFF113226),
    warning: Color(0xFFFBBF24),
    warningSoft: Color(0xFF3A2C0C),
    danger: Color(0xFFFB7185),
    dangerSoft: Color(0xFF3B1820),
    bg: Color(0xFF0B1217),
    surface: Color(0xFF121C23),
    surface2: Color(0xFF18242D),
    border: Color(0xFF22313B),
    borderStrong: Color(0xFF2E404C),
    text: Color(0xFFEEF4F7),
    text2: Color(0xFFA6B5C0),
    text3: Color(0xFF6E808C),
    temperature: Color(0xFFFB923C),
    humidity: Color(0xFF60A5FA),
    pressure: Color(0xFFA78BFA),
    co2: Color(0xFF2DD4BF),
  );

  @override
  AppColors copyWith({
    Color? primary,
    Color? primarySoft,
    Color? primaryOn,
    Color? success,
    Color? successSoft,
    Color? warning,
    Color? warningSoft,
    Color? danger,
    Color? dangerSoft,
    Color? bg,
    Color? surface,
    Color? surface2,
    Color? border,
    Color? borderStrong,
    Color? text,
    Color? text2,
    Color? text3,
    Color? temperature,
    Color? humidity,
    Color? pressure,
    Color? co2,
  }) {
    return AppColors(
      primary: primary ?? this.primary,
      primarySoft: primarySoft ?? this.primarySoft,
      primaryOn: primaryOn ?? this.primaryOn,
      success: success ?? this.success,
      successSoft: successSoft ?? this.successSoft,
      warning: warning ?? this.warning,
      warningSoft: warningSoft ?? this.warningSoft,
      danger: danger ?? this.danger,
      dangerSoft: dangerSoft ?? this.dangerSoft,
      bg: bg ?? this.bg,
      surface: surface ?? this.surface,
      surface2: surface2 ?? this.surface2,
      border: border ?? this.border,
      borderStrong: borderStrong ?? this.borderStrong,
      text: text ?? this.text,
      text2: text2 ?? this.text2,
      text3: text3 ?? this.text3,
      temperature: temperature ?? this.temperature,
      humidity: humidity ?? this.humidity,
      pressure: pressure ?? this.pressure,
      co2: co2 ?? this.co2,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      primary: Color.lerp(primary, other.primary, t)!,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t)!,
      primaryOn: Color.lerp(primaryOn, other.primaryOn, t)!,
      success: Color.lerp(success, other.success, t)!,
      successSoft: Color.lerp(successSoft, other.successSoft, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningSoft: Color.lerp(warningSoft, other.warningSoft, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      dangerSoft: Color.lerp(dangerSoft, other.dangerSoft, t)!,
      bg: Color.lerp(bg, other.bg, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surface2: Color.lerp(surface2, other.surface2, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      text: Color.lerp(text, other.text, t)!,
      text2: Color.lerp(text2, other.text2, t)!,
      text3: Color.lerp(text3, other.text3, t)!,
      temperature: Color.lerp(temperature, other.temperature, t)!,
      humidity: Color.lerp(humidity, other.humidity, t)!,
      pressure: Color.lerp(pressure, other.pressure, t)!,
      co2: Color.lerp(co2, other.co2, t)!,
    );
  }
}
