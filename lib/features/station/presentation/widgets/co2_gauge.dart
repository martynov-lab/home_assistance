import 'package:flutter/material.dart';

import 'package:home_assistance/theme/theme.dart';

import 'co2_gauge_painter.dart';

/// Ring gauge with the CO2 reading in the middle; animates between values.
class Co2Gauge extends StatelessWidget {
  const Co2Gauge({
    super.key,
    required this.progress,
    required this.value,
    required this.unit,
    required this.color,
  });

  /// Filled share of the ring, 0..1.
  final double progress;
  final String value;
  final String unit;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return TweenAnimationBuilder<double>(
      tween: Tween(end: progress),
      duration: context.motion(AppDurations.slow),
      curve: AppCurves.standard,
      builder: (context, animated, child) => CustomPaint(
        painter: Co2GaugePainter(
          progress: animated,
          color: color,
          trackColor: colors.surface2,
          strokeWidth: AppSizes.gaugeStroke,
        ),
        child: child,
      ),
      child: SizedBox.square(
        dimension: AppSizes.gauge,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(value, style: AppText.metricHero.copyWith(color: colors.text)),
            const SizedBox(height: AppSpacing.s1),
            Text(unit, style: AppText.label.copyWith(color: colors.text2)),
          ],
        ),
      ),
    );
  }
}
