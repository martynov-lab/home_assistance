import 'battery.dart';
import 'co2_level.dart';
import 'sensor_status.dart';

/// Current readings of the station; a missing reading is `null`.
class StationState {
  const StationState({
    required this.measuredAt,
    required this.uptime,
    required this.co2,
    required this.co2Level,
    required this.co2Warming,
    required this.temperature,
    required this.humidity,
    required this.pressureHpa,
    required this.pressureMmHg,
    required this.light,
    required this.battery,
    required this.ledEnabled,
    required this.sensors,
  });

  /// Last sensor poll; `null` until the station knows the time.
  final DateTime? measuredAt;
  final Duration uptime;

  /// CO2 in ppm.
  final int? co2;
  final Co2Level? co2Level;

  /// The CO2 sensor is still warming up and reads inaccurately.
  final bool co2Warming;

  /// Temperature in °C.
  final double? temperature;

  /// Relative humidity in %.
  final double? humidity;
  final double? pressureHpa;
  final double? pressureMmHg;

  /// Raw light sensor value, 0..4095.
  final int light;
  final Battery battery;
  final bool ledEnabled;
  final SensorStatus sensors;
}
