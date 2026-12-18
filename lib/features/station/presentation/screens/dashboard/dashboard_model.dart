import 'dart:async';

import 'package:elementary/elementary.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:home_assistance/di/station_providers.dart';
import 'package:home_assistance/features/station/domain/entities/history_range.dart';
import 'package:home_assistance/features/station/domain/entities/live_station.dart';
import 'package:home_assistance/features/station/domain/entities/station_history.dart';
import 'package:home_assistance/features/station/domain/repositories/station_repository.dart';
import 'package:home_assistance/features/station/domain/services/live_station_service.dart';

/// Live readings and the last hour of history for the dashboard.
class DashboardModel extends ElementaryModel {
  DashboardModel(ProviderContainer container)
    : _live = container.read(liveStationServiceProvider),
      _repository = container.read(stationRepositoryProvider);

  final LiveStationService _live;
  final StationRepository _repository;
  late final ValueNotifier<LiveStation> _station = ValueNotifier(_live.current);
  StreamSubscription<LiveStation>? _subscription;

  ValueListenable<LiveStation> get station => _station;

  @override
  void init() {
    super.init();
    _subscription = _live.changes.listen((value) => _station.value = value);
  }

  Future<void> refresh() => _live.refresh();

  Future<StationHistory> loadHourHistory() =>
      _repository.fetchHistory(HistoryRange.hour);

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    _station.dispose();
    super.dispose();
  }
}
