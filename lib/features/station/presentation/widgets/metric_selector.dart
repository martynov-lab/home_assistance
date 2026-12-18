import 'package:flutter/material.dart';

import 'package:home_assistance/features/station/domain/entities/metric.dart';
import 'package:home_assistance/theme/theme.dart';

import '../formatting/metric_presentation.dart';

/// Chips to pick the charted metric.
class MetricSelector extends StatelessWidget {
  const MetricSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final Metric selected;
  final ValueChanged<Metric> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Wrap(
      spacing: AppSpacing.s2,
      runSpacing: AppSpacing.s2,
      children: [
        for (final metric in Metric.values)
          ChoiceChip(
            showCheckmark: false,
            avatar: Icon(
              metric.icon,
              size: AppSizes.iconSm,
              color: metric.color(colors),
            ),
            label: Text(metric.label),
            selected: metric == selected,
            onSelected: (_) => onChanged(metric),
          ),
      ],
    );
  }
}
