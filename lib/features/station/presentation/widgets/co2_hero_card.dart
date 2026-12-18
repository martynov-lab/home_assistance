import 'package:flutter/material.dart';

import 'package:home_assistance/features/station/domain/entities/co2_level.dart';
import 'package:home_assistance/features/station/domain/entities/metric.dart';
import 'package:home_assistance/theme/theme.dart';
import 'package:home_assistance/widgets/widgets.dart';

import '../formatting/metric_presentation.dart';
import 'co2_gauge.dart';

/// Main card: the CO2 gauge, its band and the warm-up note.
class Co2HeroCard extends StatelessWidget {
  const Co2HeroCard({
    super.key,
    required this.co2,
    required this.level,
    required this.warming,
    required this.gaugeMax,
    required this.onTap,
  });

  final int? co2;
  final Co2Level? level;

  /// The sensor is still warming up.
  final bool warming;

  /// CO2 at which the ring is full, ppm.
  final int gaugeMax;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final value = co2;
    return AppCard(
      onTap: onTap,
      semanticLabel: 'CO2 ${value ?? 'unknown'} ppm, ${level.label}',
      padding: const EdgeInsets.all(AppSpacing.s6),
      child: Column(
        children: [
          Co2Gauge(
            progress: value == null ? 0 : value / gaugeMax,
            value: Metric.co2.format(value?.toDouble()),
            unit: 'ppm CO₂',
            color: level.color(colors),
          ),
          const SizedBox(height: AppSpacing.s4),
          AppStatusChip(
            label: level.label,
            color: level.color(colors),
            background: level.softColor(colors),
          ),
          if (warming) ...[
            const SizedBox(height: AppSpacing.s3),
            Text(
              'Sensor is warming up, readings are approximate',
              style: AppText.caption.copyWith(color: colors.text3),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}
