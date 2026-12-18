import 'package:flutter/material.dart';

import 'package:home_assistance/theme/theme.dart';

/// Tappable row that runs a station command.
class ActionRow extends StatelessWidget {
  const ActionRow({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.destructive = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  /// `null` disables the row.
  final VoidCallback? onTap;

  /// Paints the icon and title in the danger color.
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final accent = destructive ? colors.danger : colors.text;
    return ListTile(
      enabled: onTap != null,
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.s5),
      leading: Icon(icon, color: destructive ? colors.danger : colors.text2),
      title: Text(title, style: AppText.title.copyWith(color: accent)),
      subtitle: Text(
        subtitle,
        style: AppText.caption.copyWith(color: colors.text2),
      ),
    );
  }
}
