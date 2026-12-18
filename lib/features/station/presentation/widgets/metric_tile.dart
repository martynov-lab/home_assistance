import 'package:flutter/material.dart';

import 'package:home_assistance/theme/theme.dart';
import 'package:home_assistance/widgets/widgets.dart';

/// Tile with one reading, an optional sparkline and a footer note.
class MetricTile extends StatelessWidget {
  const MetricTile({
    super.key,
    required this.label,
    required this.value,
    required this.unit,
    required this.icon,
    required this.color,
    this.trend = const [],
    this.footer,
    this.onTap,
  });

  final String label;
  final String value;
  final String unit;
  final IconData icon;

  /// Accent of the icon badge and the sparkline.
  final Color color;

  /// Recent values for the sparkline; hidden when shorter than two.
  final List<double> trend;
  final String? footer;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final note = footer;
    return AppCard(
      onTap: onTap,
      semanticLabel: '$label $value $unit',
      padding: const EdgeInsets.all(AppSpacing.s4),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSizes.tileMinHeight),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: AppOpacities.badge),
                    borderRadius: AppRadii.rSm,
                  ),
                  child: SizedBox.square(
                    dimension: AppSizes.metricBadge,
                    child: Icon(icon, color: color, size: AppSizes.iconMd),
                  ),
                ),
                const SizedBox(width: AppSpacing.s3),
                Expanded(
                  child: Text(
                    label,
                    style: AppText.label.copyWith(color: colors.text2),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s3),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: value),
                  TextSpan(
                    text: ' $unit',
                    style: AppText.label.copyWith(color: colors.text3),
                  ),
                ],
              ),
              style: AppText.metric.copyWith(color: colors.text),
            ),
            const SizedBox(height: AppSpacing.s2),
            if (trend.length > 1)
              AppSparkline(values: trend, color: color)
            else if (note != null)
              Text(note, style: AppText.caption.copyWith(color: colors.text3)),
          ],
        ),
      ),
    );
  }
}
