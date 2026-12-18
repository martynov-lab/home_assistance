import 'package:flutter/material.dart';

import 'package:home_assistance/theme/theme.dart';

/// Small caption above a group of cards.
class AppSectionHeader extends StatelessWidget {
  const AppSectionHeader(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.s1,
        top: AppSpacing.s6,
        bottom: AppSpacing.s2,
      ),
      child: Text(
        title.toUpperCase(),
        style: AppText.caption.copyWith(
          color: context.colors.text3,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
