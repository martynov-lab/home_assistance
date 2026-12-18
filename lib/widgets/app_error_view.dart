import 'package:flutter/material.dart';

import 'package:home_assistance/theme/theme.dart';
import 'package:home_assistance/widgets/app_card.dart';

/// Card explaining a failed load, with a retry button.
class AppErrorView extends StatelessWidget {
  const AppErrorView({
    super.key,
    required this.title,
    required this.message,
    required this.onRetry,
    this.icon = Icons.wifi_off_rounded,
  });

  final String title;
  final String message;
  final VoidCallback onRetry;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.s6),
      child: Column(
        children: [
          Icon(icon, size: AppSizes.metricBadge, color: colors.text3),
          const SizedBox(height: AppSpacing.s3),
          Text(
            title,
            style: AppText.title.copyWith(color: colors.text),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.s2),
          Text(
            message,
            style: AppText.body.copyWith(color: colors.text2),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.s4),
          OutlinedButton(onPressed: onRetry, child: const Text('Try again')),
        ],
      ),
    );
  }
}
