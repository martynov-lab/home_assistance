import 'dart:async';

import 'package:elementary/elementary.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:home_assistance/core/config/app_config.dart';
import 'package:home_assistance/core/error/failures.dart';
import 'package:home_assistance/features/station/domain/entities/live_station.dart';
import 'package:home_assistance/features/station/domain/entities/metric.dart';
import 'package:home_assistance/features/station/domain/entities/station_history.dart';

import '../../formatting/time_format.dart';
import '../charts/charts_page.dart';
import 'dashboard_model.dart';
import 'dashboard_page.dart';

DashboardWidgetModel dashboardWidgetModelFactory(BuildContext context) =>
    DashboardWidgetModel(
      DashboardModel(ProviderScope.containerOf(context, listen: false)),
    );

/// Dashboard screen state: readings, sparklines and the "updated ago" clock.
class DashboardWidgetModel extends WidgetModel<DashboardPage, DashboardModel> {
  DashboardWidgetModel(super.model);

  /// CO2 at which the gauge ring is full.
  static const int gaugeMaxCo2 = 2000;

  static const Duration _clockTick = Duration(seconds: 5);

  final ValueNotifier<StationHistory?> _history = ValueNotifier(null);
  final ValueNotifier<DateTime> _now = ValueNotifier(DateTime.now());
  Timer? _clock;
  Timer? _historyTimer;

  ValueListenable<LiveStation> get station => model.station;
  ValueListenable<StationHistory?> get history => _history;

  /// Ticks to keep "updated ago" labels fresh.
  ValueListenable<DateTime> get now => _now;

  @override
  void initWidgetModel() {
    super.initWidgetModel();
    unawaited(_loadHistory());
    _clock = Timer.periodic(_clockTick, (_) => _now.value = DateTime.now());
    _historyTimer = Timer.periodic(
      AppConfig.historyInterval,
      (_) => unawaited(_loadHistory()),
    );
  }

  void retry() => unawaited(refresh());

  Future<void> refresh() async {
    await Future.wait([model.refresh(), _loadHistory()]);
  }

  /// "12 s ago" for the last reading; `null` before the first one.
  String? updatedLabel(LiveStation station, DateTime now) =>
      switch (station.updatedAt) {
        final DateTime time => formatAgo(time, now),
        null => null,
      };

  /// Text of the last poll failure.
  String errorText(LiveStation station) => switch (station.error) {
    final Failure failure => failure.message,
    null => '',
  };

  void openMetric(Metric metric) => context.go(ChartsPage.locationFor(metric));

  Future<void> _loadHistory() async {
    try {
      _history.value = await model.loadHourHistory();
    } on Failure {
      // Sparklines stay as they were; the live status shows the problem.
    }
  }

  @override
  void dispose() {
    _clock?.cancel();
    _historyTimer?.cancel();
    _history.dispose();
    _now.dispose();
    super.dispose();
  }
}
