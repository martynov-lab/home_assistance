import 'package:flutter/material.dart';

import 'package:home_assistance/theme/theme.dart';

/// One summary figure under the chart.
class ChartStat extends StatelessWidget {
  const ChartStat({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      children: [
        Text(label, style: AppText.caption.copyWith(color: colors.text3)),
        const SizedBox(height: AppSpacing.s1),
        Text(value, style: AppText.title.copyWith(color: colors.text)),
      ],
    );
  }
}
