import 'package:flutter/material.dart';

import 'package:home_assistance/theme/theme.dart';
import 'package:home_assistance/widgets/widgets.dart';

/// Explains why a chart has no samples yet.
class HistoryEmpty extends StatelessWidget {
  const HistoryEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.s6),
      child: Column(
        children: [
          Icon(
            Icons.timeline_rounded,
            size: AppSizes.metricBadge,
            color: colors.text3,
          ),
          const SizedBox(height: AppSpacing.s3),
          Text(
            'No history yet',
            style: AppText.title.copyWith(color: colors.text),
          ),
          const SizedBox(height: AppSpacing.s2),
          Text(
            'The station keeps history in memory: it starts three minutes '
            'after power-on and resets on reboot.',
            style: AppText.body.copyWith(color: colors.text2),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
