import 'package:flutter/material.dart';

import 'package:home_assistance/theme/tokens/app_colors.dart';
import 'package:home_assistance/theme/tokens/app_dimens.dart';
import 'package:home_assistance/theme/tokens/app_shadows.dart';

/// Access to design tokens and the current layout from any widget.
extension AppThemeContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
  AppShadows get shadows => Theme.of(this).extension<AppShadows>()!;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  bool get isMobile => MediaQuery.sizeOf(this).width < AppBreakpoints.tablet;

  /// Whether the user asked to reduce motion.
  bool get reduceMotion => MediaQuery.disableAnimationsOf(this);

  /// Animation duration adjusted for [reduceMotion].
  Duration motion(Duration duration) => reduceMotion ? Duration.zero : duration;
}
