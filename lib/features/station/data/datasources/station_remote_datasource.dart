import 'package:home_assistance/core/network/api_client.dart';

/// Raw JSON endpoints of the station API.
class StationRemoteDatasource {
  const StationRemoteDatasource(this._api);

  final ApiClient _api;

  Future<Map<String, dynamic>> getState() => _api.get('/state');

  Future<Map<String, dynamic>> getHistory(String range) =>
      _api.get('/history', query: {'range': range});

  Future<Map<String, dynamic>> getInfo() => _api.get('/info');

  Future<Map<String, dynamic>> getSettings() => _api.get('/settings');

  Future<Map<String, dynamic>> postSettings(Map<String, dynamic> patch) =>
      _api.post('/settings', data: patch);

  Future<void> calibrateCo2() =>
      _api.post('/co2/calibrate', data: {'confirm': true});

  Future<void> reboot() => _api.post('/reboot');
}
