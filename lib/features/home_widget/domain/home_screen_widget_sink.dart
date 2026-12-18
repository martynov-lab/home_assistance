import 'package:home_assistance/features/station/domain/entities/station_state.dart';

/// Home screen widget that mirrors the latest readings.
abstract interface class HomeScreenWidgetSink {
  /// Stores [state] for the widget and redraws it.
  Future<void> publish(StationState state, DateTime updatedAt);

  /// Tells the widget where to poll the station on its own.
  Future<void> setBaseUrl(String baseUrl);
}
