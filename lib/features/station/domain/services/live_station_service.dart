import 'dart:async';

import 'package:home_assistance/core/error/failures.dart';
import 'package:home_assistance/features/home_widget/domain/home_screen_widget_sink.dart';

import '../entities/live_station.dart';
import '../repositories/station_repository.dart';

/// Polls the station while started and shares the latest readings.
class LiveStationService {
  LiveStationService(
    this._repository,
    this._widget, {
    required this._interval,
    this._now = DateTime.now,
  });

  final StationRepository _repository;
  final HomeScreenWidgetSink _widget;
  final Duration _interval;
  final DateTime Function() _now;
  final StreamController<LiveStation> _changes = StreamController.broadcast();

  LiveStation _current = const LiveStation();
  Timer? _timer;
  Future<void>? _polling;

  LiveStation get current => _current;
  Stream<LiveStation> get changes => _changes.stream;

  /// Starts periodic polling with an immediate first request.
  void start() {
    if (_timer != null) return;
    unawaited(refresh());
    _timer = Timer.periodic(_interval, (_) => unawaited(refresh()));
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  /// Polls now; concurrent calls share one request.
  Future<void> refresh() =>
      _polling ??= _poll().whenComplete(() => _polling = null);

  void dispose() {
    stop();
    unawaited(_changes.close());
  }

  Future<void> _poll() async {
    try {
      final state = await _repository.fetchState();
      final updatedAt = _now();
      _apply(LiveStation(state: state, updatedAt: updatedAt));
      await _publishToWidget(() => _widget.publish(state, updatedAt));
    } on Failure catch (failure) {
      _apply(_current.failed(failure));
    }
  }

  /// A widget failure must not break polling.
  Future<void> _publishToWidget(Future<void> Function() publish) async {
    try {
      await publish();
    } on Exception {
      // The widget keeps its previous readings.
    }
  }

  void _apply(LiveStation next) {
    _current = next;
    if (!_changes.isClosed) _changes.add(next);
  }
}
