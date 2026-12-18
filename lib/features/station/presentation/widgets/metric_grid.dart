import 'package:flutter/material.dart';

import 'package:home_assistance/theme/theme.dart';

/// Two tiles per row on phones, three on wider screens.
class MetricGrid extends StatelessWidget {
  const MetricGrid({super.key, required this.children});

  final List<Widget> children;

  static const int _phoneColumns = 2;
  static const int _wideColumns = 3;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth < AppBreakpoints.tablet
            ? _phoneColumns
            : _wideColumns;
        final width =
            (constraints.maxWidth - AppSpacing.s3 * (columns - 1)) / columns;
        return Wrap(
          spacing: AppSpacing.s3,
          runSpacing: AppSpacing.s3,
          children: [
            for (final child in children) SizedBox(width: width, child: child),
          ],
        );
      },
    );
  }
}
