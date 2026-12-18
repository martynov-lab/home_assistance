import 'package:elementary/elementary.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:home_assistance/di/app_providers.dart';
import 'package:home_assistance/di/connection_providers.dart';
import 'package:home_assistance/di/core_providers.dart';
import 'package:home_assistance/di/home_widget_providers.dart';
import 'package:home_assistance/di/station_providers.dart';
import 'package:home_assistance/features/station/domain/services/live_station_service.dart';
import 'package:home_assistance/theme/theme.dart';

/// What the app root needs: the router, the theme and live polling.
class AppModel extends ElementaryModel {
  AppModel(ProviderContainer container)
    : router = container.read(appRouterProvider),
      _theme = container.read(themeControllerProvider),
      _live = container.read(liveStationServiceProvider) {
    // Widget address sync and station search run for the app lifetime.
    container
      ..read(widgetAddressSyncProvider)
      ..read(stationRediscoveryProvider);
  }

  final GoRouter router;
  final ThemeController _theme;
  final LiveStationService _live;

  ValueListenable<ThemeMode> get themeMode => _theme;

  void startPolling() => _live.start();

  void stopPolling() => _live.stop();
}
