import '../entities/station_settings.dart';
import '../repositories/station_repository.dart';

/// Validates settings and stores them on the station.
class SaveStationSettings {
  const SaveStationSettings(this._repository);

  final StationRepository _repository;

  Future<StationSettings> call(StationSettings settings) async {
    settings.validate();
    return _repository.updateSettings(settings);
  }
}
