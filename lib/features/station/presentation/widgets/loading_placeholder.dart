import 'package:flutter/material.dart';

import 'package:home_assistance/theme/theme.dart';

/// Spinner shown while data loads.
class LoadingPlaceholder extends StatelessWidget {
  const LoadingPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.s12),
      child: Center(child: CircularProgressIndicator()),
    );
  }
}
