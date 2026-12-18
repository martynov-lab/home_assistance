import 'package:elementary/elementary.dart';
import 'package:flutter/material.dart';

import 'package:home_assistance/app_wm.dart';
import 'package:home_assistance/theme/theme.dart';

/// The app root: theme and router.
class HomeAssistanceApp extends ElementaryWidget<AppWidgetModel> {
  const HomeAssistanceApp({super.key}) : super(appWidgetModelFactory);

  @override
  Widget build(AppWidgetModel wm) {
    return ValueListenableBuilder(
      valueListenable: wm.themeMode,
      builder: (_, themeMode, _) => MaterialApp.router(
        title: 'Home Assistance',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: themeMode,
        themeAnimationDuration: AppDurations.slow,
        themeAnimationCurve: AppCurves.standard,
        routerConfig: wm.router,
      ),
    );
  }
}
