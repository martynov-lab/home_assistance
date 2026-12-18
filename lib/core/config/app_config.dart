/// Build settings and network timings.
class AppConfig {
  const AppConfig._();

  /// Station address used until the user saves another one.
  static const String defaultDeviceAddress = String.fromEnvironment(
    'METEO_ADDRESS',
    defaultValue: 'meteo.local',
  );

  /// Path of the API root on the station.
  static const String apiPath = '/api/v1';

  /// The station polls its sensors every 10 seconds.
  static const Duration pollInterval = Duration(seconds: 10);

  /// How often charts reload history while visible.
  static const Duration historyInterval = Duration(minutes: 1);

  /// Minimum pause between automatic station searches.
  static const Duration rediscoveryCooldown = Duration(minutes: 1);

  static const Duration connectTimeout = Duration(seconds: 4);
  static const Duration requestTimeout = Duration(seconds: 8);
}
