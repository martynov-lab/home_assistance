/// Climate sensor model; BMP280 has no humidity.
enum ClimateSensor { bme280, bmp280 }

/// Which sensors the station found at startup.
class SensorStatus {
  const SensorStatus({
    required this.climate,
    required this.co2Ok,
    required this.rtcOk,
  });

  /// `null` when no climate sensor was found.
  final ClimateSensor? climate;

  /// MH-Z19B answers.
  final bool co2Ok;

  /// DS3231 clock found.
  final bool rtcOk;
}
