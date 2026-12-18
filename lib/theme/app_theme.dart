import 'package:flutter/material.dart';

import 'package:home_assistance/theme/tokens/app_colors.dart';
import 'package:home_assistance/theme/tokens/app_dimens.dart';
import 'package:home_assistance/theme/tokens/app_shadows.dart';
import 'package:home_assistance/theme/tokens/app_typography.dart';

/// Builds the app [ThemeData] from design system tokens.
abstract final class AppTheme {
  static ThemeData light() =>
      _build(Brightness.light, AppColors.light, AppShadows.light);
  static ThemeData dark() =>
      _build(Brightness.dark, AppColors.dark, AppShadows.dark);

  static ThemeData _build(
    Brightness brightness,
    AppColors colors,
    AppShadows shadows,
  ) {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: colors.primary,
          brightness: brightness,
        ).copyWith(
          primary: colors.primary,
          onPrimary: colors.primaryOn,
          secondaryContainer: colors.primarySoft,
          onSecondaryContainer: colors.text,
          surface: colors.surface,
          onSurface: colors.text,
          onSurfaceVariant: colors.text2,
          error: colors.danger,
          outline: colors.border,
          outlineVariant: colors.border,
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: colors.bg,
      canvasColor: colors.bg,
      fontFamily: AppText.textFamily,
      textTheme: _textTheme(colors),
      iconTheme: IconThemeData(color: colors.text2, size: AppSizes.iconLg),
      dividerTheme: DividerThemeData(
        color: colors.border,
        thickness: AppSizes.borderThin,
        space: AppSizes.borderThin,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.bg,
        surfaceTintColor: Colors.transparent,
        foregroundColor: colors.text,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppText.h1.copyWith(color: colors.text),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: colors.primarySoft,
        labelTextStyle: WidgetStatePropertyAll(
          AppText.caption.copyWith(color: colors.text2),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? colors.primary
                : colors.text3,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surface2,
        hintStyle: AppText.body.copyWith(color: colors.text3),
        labelStyle: AppText.label.copyWith(color: colors.text2),
        errorStyle: AppText.caption.copyWith(color: colors.danger),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s4,
          vertical: AppSpacing.s3,
        ),
        border: _inputBorder(colors.border, AppSizes.borderThin),
        enabledBorder: _inputBorder(colors.border, AppSizes.borderThin),
        focusedBorder: _inputBorder(colors.primary, AppSizes.borderThick),
        errorBorder: _inputBorder(colors.danger, AppSizes.borderThin),
        focusedErrorBorder: _inputBorder(colors.danger, AppSizes.borderThick),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.primaryOn,
          textStyle: AppText.label,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s5,
            vertical: AppSpacing.s3,
          ),
          shape: const RoundedRectangleBorder(borderRadius: AppRadii.rMd),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.text,
          textStyle: AppText.label,
          side: BorderSide(color: colors.borderStrong),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s5,
            vertical: AppSpacing.s3,
          ),
          shape: const RoundedRectangleBorder(borderRadius: AppRadii.rMd),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          backgroundColor: colors.surface,
          selectedBackgroundColor: colors.primarySoft,
          selectedForegroundColor: colors.primary,
          foregroundColor: colors.text2,
          side: BorderSide(color: colors.border),
          textStyle: AppText.label,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colors.surface,
        selectedColor: colors.primarySoft,
        side: BorderSide(color: colors.border),
        labelStyle: AppText.label.copyWith(color: colors.text),
        shape: const RoundedRectangleBorder(borderRadius: AppRadii.rPill),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? colors.primaryOn
              : colors.text3,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? colors.primary
              : colors.surface2,
        ),
        trackOutlineColor: WidgetStatePropertyAll(colors.border),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: colors.primary,
        inactiveTrackColor: colors.border,
        thumbColor: colors.primary,
        overlayColor: colors.primarySoft,
        valueIndicatorColor: colors.text,
        valueIndicatorTextStyle: AppText.label.copyWith(color: colors.surface),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: AppRadii.rXl),
        titleTextStyle: AppText.h2.copyWith(color: colors.text),
        contentTextStyle: AppText.body.copyWith(color: colors.text2),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.text,
        contentTextStyle: AppText.body.copyWith(color: colors.surface),
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(borderRadius: AppRadii.rLg),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colors.primary,
        refreshBackgroundColor: colors.surface,
      ),
      extensions: <ThemeExtension<dynamic>>[colors, shadows],
    );
  }

  static OutlineInputBorder _inputBorder(Color color, double width) =>
      OutlineInputBorder(
        borderRadius: AppRadii.rMd,
        borderSide: BorderSide(color: color, width: width),
      );

  static TextTheme _textTheme(AppColors colors) {
    final textColor = colors.text;
    return TextTheme(
      headlineLarge: AppText.h1.copyWith(color: textColor),
      headlineMedium: AppText.h1.copyWith(color: textColor),
      headlineSmall: AppText.h2.copyWith(color: textColor),
      titleLarge: AppText.title.copyWith(color: textColor),
      titleMedium: AppText.label.copyWith(color: textColor),
      bodyLarge: AppText.body.copyWith(color: textColor),
      bodyMedium: AppText.body.copyWith(color: textColor),
      bodySmall: AppText.caption.copyWith(color: colors.text2),
      labelLarge: AppText.label.copyWith(color: textColor),
      labelMedium: AppText.caption.copyWith(color: colors.text2),
    );
  }
}
