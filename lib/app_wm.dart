import 'package:elementary/elementary.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:home_assistance/app.dart';
import 'package:home_assistance/app_model.dart';

AppWidgetModel appWidgetModelFactory(BuildContext context) =>
    AppWidgetModel(AppModel(ProviderScope.containerOf(context, listen: false)));

/// Root screen logic: polling follows the app lifecycle.
class AppWidgetModel extends WidgetModel<HomeAssistanceApp, AppModel>
    with WidgetsBindingObserver {
  AppWidgetModel(super.model);

  GoRouter get router => model.router;
  ValueListenable<ThemeMode> get themeMode => model.themeMode;

  @override
  void initWidgetModel() {
    super.initWidgetModel();
    WidgetsBinding.instance.addObserver(this);
    model.startPolling();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    model.stopPolling();
    super.dispose();
  }

  /// The station is polled only while the app is on screen.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        model.startPolling();
      case AppLifecycleState.paused || AppLifecycleState.detached:
        model.stopPolling();
      case AppLifecycleState.inactive || AppLifecycleState.hidden:
        break;
    }
  }
}
