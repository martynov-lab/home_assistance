import 'package:flutter/material.dart';

import 'package:home_assistance/theme/theme.dart';

/// Label on the left, value on the right.
class InfoRow extends StatelessWidget {
  const InfoRow({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s5,
        vertical: AppSpacing.s3,
      ),
      child: Row(
        children: [
          Text(label, style: AppText.body.copyWith(color: colors.text2)),
          const SizedBox(width: AppSpacing.s4),
          Expanded(
            child: SelectableText(
              value,
              style: AppText.label.copyWith(color: colors.text),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
