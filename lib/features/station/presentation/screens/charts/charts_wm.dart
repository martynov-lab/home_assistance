import 'dart:async';

import 'package:elementary/elementary.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:home_assistance/core/async/async_state.dart';
import 'package:home_assistance/core/config/app_config.dart';
import 'package:home_assistance/core/error/failures.dart';
import 'package:home_assistance/features/station/domain/entities/history_point.dart';
import 'package:home_assistance/features/station/domain/entities/history_range.dart';
import 'package:home_assistance/features/station/domain/entities/history_stats.dart';
import 'package:home_assistance/features/station/domain/entities/metric.dart';
import 'package:home_assistance/features/station/domain/entities/station_history.dart';

import 'charts_model.dart';
import 'charts_page.dart';

ChartsWidgetModel chartsWidgetModelFactory(BuildContext context) =>
    ChartsWidgetModel(
      ChartsModel(ProviderScope.containerOf(context, listen: false)),
    );

/// Charts screen state: the metric, the range and the loaded history.
class ChartsWidgetModel extends WidgetModel<ChartsPage, ChartsModel> {
  ChartsWidgetModel(super.model);

  late final ValueNotifier<Metric> _metric = ValueNotifier(
    widget.initialMetric ?? Metric.co2,
  );
  final ValueNotifier<HistoryRange> _range = ValueNotifier(HistoryRange.hour);
  final ValueNotifier<AsyncState<StationHistory>> _history = ValueNotifier(
    const AsyncPending(),
  );
  Timer? _timer;

  ValueListenable<Metric> get metric => _metric;
  ValueListenable<HistoryRange> get range => _range;
  ValueListenable<AsyncState<StationHistory>> get history => _history;

  /// Distance between time labels for the current range.
  Duration get labelInterval => switch (_range.value) {
    HistoryRange.hour => const Duration(minutes: 15),
    HistoryRange.day => const Duration(hours: 6),
  };

  @override
  void initWidgetModel() {
    super.initWidgetModel();
    unawaited(reload());
    _timer = Timer.periodic(
      AppConfig.historyInterval,
      (_) => unawaited(_load(keepCurrent: true)),
    );
  }

  @override
  void didUpdateWidget(ChartsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    final requested = widget.initialMetric;
    if (requested != null && requested != oldWidget.initialMetric) {
      _metric.value = requested;
    }
  }

  void selectMetric(Metric metric) => _metric.value = metric;

  void selectRange(HistoryRange range) {
    if (range == _range.value) return;
    _range.value = range;
    unawaited(reload());
  }

  void retry() => unawaited(reload());

  Future<void> reload() => _load(keepCurrent: false);

  /// Samples of the selected metric with times.
  List<HistoryPoint> pointsOf(StationHistory history) =>
      history.points(_metric.value, now: DateTime.now());

  HistoryStats? statsOf(StationHistory history) =>
      HistoryStats.of(history.values(_metric.value));

  /// Failure text for the error card.
  String errorText(Object error) => switch (error) {
    final Failure failure => failure.message,
    _ => 'Something went wrong',
  };

  Future<void> _load({required bool keepCurrent}) async {
    if (!keepCurrent) _history.value = const AsyncPending();
    final range = _range.value;
    final next = await AsyncState.guard(() => model.loadHistory(range));
    // A background reload must not replace a good chart with an error.
    if (keepCurrent && next is AsyncFailed) return;
    if (range == _range.value) _history.value = next;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _metric.dispose();
    _range.dispose();
    _history.dispose();
    super.dispose();
  }
}
