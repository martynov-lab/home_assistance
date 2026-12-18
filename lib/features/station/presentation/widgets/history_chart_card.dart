import 'package:flutter/material.dart';

import 'package:home_assistance/features/station/domain/entities/history_point.dart';
import 'package:home_assistance/features/station/domain/entities/history_stats.dart';
import 'package:home_assistance/features/station/domain/entities/metric.dart';
import 'package:home_assistance/theme/theme.dart';
import 'package:home_assistance/widgets/widgets.dart';

import '../formatting/metric_presentation.dart';
import 'chart_stat.dart';
import 'history_chart.dart';

/// Card with the selected metric: latest value, chart and min/avg/max.
class HistoryChartCard extends StatelessWidget {
  const HistoryChartCard({
    super.key,
    required this.metric,
    required this.points,
    required this.stats,
    required this.labelInterval,
  });

  final Metric metric;
  final List<HistoryPoint> points;
  final HistoryStats stats;
  final Duration labelInterval;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppCard(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s4,
        AppSpacing.s5,
        AppSpacing.s5,
        AppSpacing.s5,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: AppSpacing.s2),
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: metric.format(stats.latest)),
                  TextSpan(
                    text: ' ${metric.unit}',
                    style: AppText.label.copyWith(color: colors.text3),
                  ),
                ],
              ),
              style: AppText.metric.copyWith(color: colors.text),
            ),
          ),
          const SizedBox(height: AppSpacing.s4),
          HistoryChart(
            points: points,
            color: metric.color(colors),
            labelInterval: labelInterval,
            formatValue: metric.format,
            unit: metric.unit,
          ),
          const SizedBox(height: AppSpacing.s4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ChartStat(label: 'Min', value: metric.format(stats.min)),
              ChartStat(label: 'Average', value: metric.format(stats.average)),
              ChartStat(label: 'Max', value: metric.format(stats.max)),
            ],
          ),
        ],
      ),
    );
  }
}
