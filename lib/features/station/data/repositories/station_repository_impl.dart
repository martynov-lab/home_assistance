import 'package:home_assistance/core/error/failures.dart';

import '../../domain/entities/device_info.dart';
import '../../domain/entities/history_range.dart';
import '../../domain/entities/station_history.dart';
import '../../domain/entities/station_settings.dart';
import '../../domain/entities/station_state.dart';
import '../../domain/repositories/station_repository.dart';
import '../datasources/station_remote_datasource.dart';
import '../mappers/station_json.dart';

/// [StationRepository] over the station HTTP API.
class StationRepositoryImpl implements StationRepository {
  const StationRepositoryImpl(this._remote);

  final StationRemoteDatasource _remote;

  @override
  Future<StationState> fetchState() async =>
      _parse(await _remote.getState(), stationStateFromJson);

  @override
  Future<StationHistory> fetchHistory(HistoryRange range) async =>
      _parse(await _remote.getHistory(range.wire), stationHistoryFromJson);

  @override
  Future<DeviceInfo> fetchInfo() async =>
      _parse(await _remote.getInfo(), deviceInfoFromJson);

  @override
  Future<StationSettings> fetchSettings() async =>
      _parse(await _remote.getSettings(), stationSettingsFromJson);

  @override
  Future<StationSettings> updateSettings(StationSettings settings) async =>
      _parse(
        await _remote.postSettings(stationSettingsToJson(settings)),
        stationSettingsFromJson,
      );

  @override
  Future<void> calibrateCo2() => _remote.calibrateCo2();

  @override
  Future<void> reboot() => _remote.reboot();

  /// Maps a body that does not match the contract to [ApiFailure].
  static T _parse<T>(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) parse,
  ) {
    try {
      return parse(json);
    } on TypeError catch (error, stackTrace) {
      Error.throwWithStackTrace(
        ApiFailure('The station sent data in an unknown format', cause: error),
        stackTrace,
      );
    }
  }
}
