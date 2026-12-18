import 'package:flutter/material.dart';

import 'package:home_assistance/theme/theme.dart';

/// Setting with a title, a hint and a switch; disabled without [onChanged].
class SwitchRow extends StatelessWidget {
  const SwitchRow({
    super.key,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SwitchListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.s5),
      title: Text(title, style: AppText.title.copyWith(color: colors.text)),
      subtitle: Text(
        subtitle,
        style: AppText.caption.copyWith(color: colors.text2),
      ),
      value: value,
      onChanged: onChanged,
    );
  }
}
