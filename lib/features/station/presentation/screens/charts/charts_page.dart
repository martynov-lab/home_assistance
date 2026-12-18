import 'package:elementary/elementary.dart';
import 'package:flutter/material.dart';

import 'package:home_assistance/core/async/async_state.dart';
import 'package:home_assistance/features/station/domain/entities/metric.dart';
import 'package:home_assistance/theme/theme.dart';
import 'package:home_assistance/widgets/widgets.dart';

import '../../widgets/loading_placeholder.dart';
import '../../widgets/history_chart_card.dart';
import '../../widgets/history_empty.dart';
import '../../widgets/metric_selector.dart';
import '../../widgets/range_selector.dart';
import 'charts_wm.dart';

/// History charts of the station readings.
class ChartsPage extends ElementaryWidget<ChartsWidgetModel> {
  const ChartsPage({super.key, this.initialMetric})
    : super(chartsWidgetModelFactory);

  static const routePath = '/charts';

  /// Location that opens the charts on [metric].
  static String locationFor(Metric metric) =>
      '$routePath?metric=${metric.name}';

  /// Metric to show; the screen keeps its own choice when `null`.
  final Metric? initialMetric;

  @override
  Widget build(ChartsWidgetModel wm) {
    return ListenableBuilder(
      listenable: Listenable.merge([wm.metric, wm.range, wm.history]),
      builder: (context, _) {
        final history = wm.history.value;
        return AppPage(
          title: 'History',
          onRefresh: wm.reload,
          children: [
            RangeSelector(range: wm.range.value, onChanged: wm.selectRange),
            const SizedBox(height: AppSpacing.s3),
            MetricSelector(
              selected: wm.metric.value,
              onChanged: wm.selectMetric,
            ),
            const SizedBox(height: AppSpacing.s4),
            switch (history) {
              AsyncPending() => const LoadingPlaceholder(),
              AsyncFailed(:final error) => AppErrorView(
                title: 'Could not load history',
                message: wm.errorText(error),
                onRetry: wm.retry,
              ),
              AsyncReady(:final value) => switch (wm.statsOf(value)) {
                final stats? => HistoryChartCard(
                  metric: wm.metric.value,
                  points: wm.pointsOf(value),
                  stats: stats,
                  labelInterval: wm.labelInterval,
                ),
                null => const HistoryEmpty(),
              },
            },
          ],
        );
      },
    );
  }
}
