import 'package:flutter/material.dart';

import 'package:home_assistance/features/station/domain/entities/metric.dart';
import 'package:home_assistance/features/station/domain/entities/station_history.dart';
import 'package:home_assistance/features/station/domain/entities/station_state.dart';
import 'package:home_assistance/theme/theme.dart';
import 'package:home_assistance/widgets/widgets.dart';

import '../formatting/metric_presentation.dart';
import 'co2_hero_card.dart';
import 'metric_grid.dart';
import 'metric_tile.dart';
import 'stale_data_banner.dart';

/// Readings: the CO2 card and the tiles of the other metrics.
class DashboardContent extends StatelessWidget {
  const DashboardContent({
    super.key,
    required this.state,
    required this.history,
    required this.co2GaugeMax,
    required this.staleMessage,
    required this.onOpenMetric,
  });

  final StationState state;

  /// Last hour for the sparklines; `null` while loading.
  final StationHistory? history;
  final int co2GaugeMax;

  /// Shown above the readings when they are outdated.
  final String? staleMessage;
  final ValueChanged<Metric> onOpenMetric;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final stale = staleMessage;
    final battery = state.battery;
    final voltage = battery.voltage;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (stale != null) ...[
          StaleDataBanner(message: stale),
          const SizedBox(height: AppSpacing.s4),
        ],
        Co2HeroCard(
          co2: state.co2,
          level: state.co2Level,
          warming: state.co2Warming,
          gaugeMax: co2GaugeMax,
          onTap: () => onOpenMetric(Metric.co2),
        ),
        const AppSectionHeader('Climate'),
        MetricGrid(
          children: [
            for (final (metric, value) in [
              (Metric.temperature, state.temperature),
              (Metric.humidity, state.humidity),
              (Metric.pressure, state.pressureMmHg),
            ])
              MetricTile(
                label: metric.label,
                value: metric.format(value),
                unit: metric.unit,
                icon: metric.icon,
                color: metric.color(colors),
                trend: history?.values(metric) ?? const [],
                onTap: () => onOpenMetric(metric),
              ),
            MetricTile(
              label: 'Battery',
              // Without a voltage the station percent is meaningless.
              value: voltage == null ? noValue : '${battery.percent}',
              unit: '%',
              icon: battery.charging
                  ? Icons.battery_charging_full_rounded
                  : Icons.battery_std_rounded,
              color: colors.success,
              footer: [
                if (battery.charging) 'Charging',
                if (voltage != null)
                  '${voltage.toStringAsFixed(2)} V'
                else
                  'No reading',
              ].join(' · '),
            ),
          ],
        ),
      ],
    );
  }
}
