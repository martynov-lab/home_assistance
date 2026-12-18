import 'package:home_assistance/core/error/failures.dart';
import 'package:home_assistance/features/home_widget/domain/home_screen_widget_sink.dart';
import 'package:home_assistance/features/station/domain/entities/device_info.dart';
import 'package:home_assistance/features/station/domain/entities/history_range.dart';
import 'package:home_assistance/features/station/domain/entities/station_history.dart';
import 'package:home_assistance/features/station/domain/entities/station_settings.dart';
import 'package:home_assistance/features/station/domain/entities/station_state.dart';
import 'package:home_assistance/features/station/domain/repositories/station_repository.dart';

/// Repository that returns preset values or throws [failure].
class FakeStationRepository implements StationRepository {
  FakeStationRepository({this.state, this.history, this.settings});

  StationState? state;
  StationHistory? history;
  StationSettings? settings;
  Failure? failure;
  final List<StationSettings> saved = [];

  @override
  Future<StationState> fetchState() async => _orFail(state);

  @override
  Future<StationHistory> fetchHistory(HistoryRange range) async =>
      _orFail(history);

  @override
  Future<DeviceInfo> fetchInfo() async =>
      throw const NetworkFailure('No connection to the station');

  @override
  Future<StationSettings> fetchSettings() async => _orFail(settings);

  @override
  Future<StationSettings> updateSettings(StationSettings value) async {
    saved.add(value);
    return settings = value;
  }

  int commands = 0;

  @override
  Future<void> calibrateCo2() async => commands++;

  @override
  Future<void> reboot() async => commands++;

  T _orFail<T>(T? value) {
    final error = failure;
    if (error != null) throw error;
    return value ?? (throw const NetworkFailure('No data'));
  }
}

/// Widget sink that records what it received.
class FakeHomeScreenWidgetSink implements HomeScreenWidgetSink {
  final List<StationState> published = [];
  final List<String> baseUrls = [];

  @override
  Future<void> publish(StationState state, DateTime updatedAt) async =>
      published.add(state);

  @override
  Future<void> setBaseUrl(String baseUrl) async => baseUrls.add(baseUrl);
}
