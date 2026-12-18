import 'package:flutter/material.dart';

import 'package:home_assistance/theme/theme.dart';

/// Warning above old readings when the last poll failed.
class StaleDataBanner extends StatelessWidget {
  const StaleDataBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.warningSoft,
        borderRadius: AppRadii.rMd,
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s3),
        child: Row(
          children: [
            Icon(
              Icons.sync_problem_rounded,
              color: colors.warning,
              size: AppSizes.iconMd,
            ),
            const SizedBox(width: AppSpacing.s3),
            Expanded(
              child: Text(
                message,
                style: AppText.label.copyWith(color: colors.text),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
