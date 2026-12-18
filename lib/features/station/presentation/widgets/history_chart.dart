import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'package:home_assistance/features/station/domain/entities/history_point.dart';
import 'package:home_assistance/theme/theme.dart';

import '../formatting/time_format.dart';

/// Line chart of one series over time; gaps break the line.
class HistoryChart extends StatelessWidget {
  const HistoryChart({
    super.key,
    required this.points,
    required this.color,
    required this.labelInterval,
    required this.formatValue,
    required this.unit,
  });

  final List<HistoryPoint> points;
  final Color color;

  /// Distance between time labels on the X axis.
  final Duration labelInterval;
  final String Function(double value) formatValue;
  final String unit;

  /// Share of the value span added above and below the line.
  static const double _verticalPadding = 0.15;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final values = [for (final point in points) ?point.value];
    final low = values.reduce((a, b) => a < b ? a : b);
    final high = values.reduce((a, b) => a > b ? a : b);
    final span = high - low;
    final pad = span == 0 ? 1.0 : span * _verticalPadding;
    final axisStyle = AppText.caption.copyWith(color: colors.text3);

    return SizedBox(
      height: AppSizes.chart,
      child: LineChart(
        LineChartData(
          minX: _x(points.first.time),
          maxX: _x(points.last.time),
          minY: low - pad,
          maxY: high + pad,
          gridData: FlGridData(
            drawVerticalLine: false,
            getDrawingHorizontalLine: (_) => FlLine(
              color: colors.border.withValues(alpha: AppOpacities.chartGrid),
              strokeWidth: AppSizes.borderThin,
            ),
          ),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: AppSizes.chartAxisLeft,
                minIncluded: false,
                maxIncluded: false,
                getTitlesWidget: (value, meta) => SideTitleWidget(
                  meta: meta,
                  child: Text(formatValue(value), style: axisStyle),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: AppSizes.chartAxisBottom,
                minIncluded: false,
                maxIncluded: false,
                interval: labelInterval.inMinutes.toDouble(),
                getTitlesWidget: (value, meta) => SideTitleWidget(
                  meta: meta,
                  child: Text(formatClock(_time(value)), style: axisStyle),
                ),
              ),
            ),
          ),
          lineTouchData: LineTouchData(
            touchTooltipData: LineTouchTooltipData(
              getTooltipColor: (_) => colors.text,
              getTooltipItems: (spots) => [
                for (final spot in spots)
                  LineTooltipItem(
                    '${formatValue(spot.y)} $unit\n${formatClock(_time(spot.x))}',
                    AppText.label.copyWith(color: colors.surface),
                  ),
              ],
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: [
                for (final point in points)
                  switch (point.value) {
                    final double value => FlSpot(_x(point.time), value),
                    null => FlSpot.nullSpot,
                  },
              ],
              isCurved: true,
              preventCurveOverShooting: true,
              color: color,
              barWidth: AppSizes.chartLine,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    color.withValues(alpha: AppOpacities.chartFillTop),
                    color.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ],
        ),
        duration: context.motion(AppDurations.base),
      ),
    );
  }

  /// X coordinate in minutes since the epoch.
  static double _x(DateTime time) =>
      time.millisecondsSinceEpoch / Duration.millisecondsPerMinute;

  static DateTime _time(double x) => DateTime.fromMillisecondsSinceEpoch(
    (x * Duration.millisecondsPerMinute).round(),
  );
}
