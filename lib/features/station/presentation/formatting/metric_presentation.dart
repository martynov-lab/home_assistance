import 'package:flutter/material.dart';

import 'package:home_assistance/features/station/domain/entities/co2_level.dart';
import 'package:home_assistance/features/station/domain/entities/metric.dart';
import 'package:home_assistance/theme/theme.dart';

/// Placeholder for a missing reading.
const String noValue = '—';

/// Labels, units, icons and colors of a [Metric].
extension MetricPresentation on Metric {
  String get label => switch (this) {
    Metric.co2 => 'CO₂',
    Metric.temperature => 'Temperature',
    Metric.humidity => 'Humidity',
    Metric.pressure => 'Pressure',
  };

  String get unit => switch (this) {
    Metric.co2 => 'ppm',
    Metric.temperature => '°C',
    Metric.humidity => '%',
    Metric.pressure => 'mmHg',
  };

  IconData get icon => switch (this) {
    Metric.co2 => Icons.air_rounded,
    Metric.temperature => Icons.thermostat_rounded,
    Metric.humidity => Icons.water_drop_rounded,
    Metric.pressure => Icons.speed_rounded,
  };

  Color color(AppColors colors) => switch (this) {
    Metric.co2 => colors.co2,
    Metric.temperature => colors.temperature,
    Metric.humidity => colors.humidity,
    Metric.pressure => colors.pressure,
  };

  /// Reading with the precision that makes sense for the metric.
  String format(double? value) {
    if (value == null) return noValue;
    return switch (this) {
      Metric.temperature => value.toStringAsFixed(1),
      Metric.co2 ||
      Metric.humidity ||
      Metric.pressure => value.round().toString(),
    };
  }
}

/// Labels and colors of a CO2 band.
extension Co2LevelPresentation on Co2Level? {
  String get label => switch (this) {
    Co2Level.good => 'Fresh air',
    Co2Level.moderate => 'Getting stuffy',
    Co2Level.high => 'Open a window',
    null => 'No data',
  };

  Color color(AppColors colors) => switch (this) {
    Co2Level.good => colors.success,
    Co2Level.moderate => colors.warning,
    Co2Level.high => colors.danger,
    null => colors.text3,
  };

  Color softColor(AppColors colors) => switch (this) {
    Co2Level.good => colors.successSoft,
    Co2Level.moderate => colors.warningSoft,
    Co2Level.high => colors.dangerSoft,
    null => colors.surface2,
  };
}
