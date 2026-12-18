import '../entities/device_info.dart';
import '../entities/history_range.dart';
import '../entities/station_history.dart';
import '../entities/station_settings.dart';
import '../entities/station_state.dart';

/// Access to the meteo station API.
abstract interface class StationRepository {
  Future<StationState> fetchState();

  Future<StationHistory> fetchHistory(HistoryRange range);

  Future<DeviceInfo> fetchInfo();

  Future<StationSettings> fetchSettings();

  /// Saves [settings] and returns what the station stored.
  Future<StationSettings> updateSettings(StationSettings settings);

  /// Sets the CO2 sensor zero to 400 ppm.
  Future<void> calibrateCo2();

  Future<void> reboot();
}
