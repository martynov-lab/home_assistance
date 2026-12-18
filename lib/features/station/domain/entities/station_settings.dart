import 'package:home_assistance/core/error/failures.dart';

/// Settings stored on the station.
class StationSettings {
  const StationSettings({
    required this.ledEnabled,
    required this.co2Abc,
    required this.co2Yellow,
    required this.co2Red,
  });

  /// Allowed range of the CO2 thresholds, ppm.
  static const int minThreshold = 400;
  static const int maxThreshold = 5000;

  /// RGB CO2 indicator is on.
  final bool ledEnabled;

  /// MH-Z19B automatic baseline calibration.
  final bool co2Abc;

  /// CO2 level from which the reading is moderate, ppm.
  final int co2Yellow;

  /// CO2 level from which the reading is high, ppm.
  final int co2Red;

  StationSettings copyWith({
    bool? ledEnabled,
    bool? co2Abc,
    int? co2Yellow,
    int? co2Red,
  }) => StationSettings(
    ledEnabled: ledEnabled ?? this.ledEnabled,
    co2Abc: co2Abc ?? this.co2Abc,
    co2Yellow: co2Yellow ?? this.co2Yellow,
    co2Red: co2Red ?? this.co2Red,
  );

  /// Throws [ValidationFailure] when the thresholds break the station rules.
  void validate() {
    for (final value in [co2Yellow, co2Red]) {
      if (value < minThreshold || value > maxThreshold) {
        throw const ValidationFailure(
          'Thresholds must be between $minThreshold and $maxThreshold ppm',
        );
      }
    }
    if (co2Red <= co2Yellow) {
      throw const ValidationFailure(
        'The high threshold must be above the moderate one',
      );
    }
  }

  @override
  bool operator ==(Object other) =>
      other is StationSettings &&
      other.ledEnabled == ledEnabled &&
      other.co2Abc == co2Abc &&
      other.co2Yellow == co2Yellow &&
      other.co2Red == co2Red;

  @override
  int get hashCode => Object.hash(ledEnabled, co2Abc, co2Yellow, co2Red);
}
