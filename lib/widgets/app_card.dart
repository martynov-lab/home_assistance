import 'package:flutter/material.dart';

import 'package:home_assistance/theme/theme.dart';

/// Design system card; with [onTap] it behaves like a button.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(AppSpacing.s5),
    this.color,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  /// Surface color; the theme surface when `null`.
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: onTap != null,
      label: semanticLabel,
      container: semanticLabel != null,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color ?? colors.surface,
          borderRadius: AppRadii.rXl,
          border: Border.all(color: colors.border),
          boxShadow: context.shadows.e1,
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: AppRadii.rXl,
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}
