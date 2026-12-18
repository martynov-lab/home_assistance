import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:home_assistance/core/config/app_config.dart';
import 'package:home_assistance/di/connection_providers.dart';
import 'package:home_assistance/di/core_providers.dart';
import 'package:home_assistance/di/home_widget_providers.dart';
import 'package:home_assistance/features/station/data/datasources/station_remote_datasource.dart';
import 'package:home_assistance/features/station/data/repositories/station_repository_impl.dart';
import 'package:home_assistance/features/station/domain/repositories/station_repository.dart';
import 'package:home_assistance/features/station/domain/services/live_station_service.dart';
import 'package:home_assistance/features/station/domain/usecases/save_station_settings.dart';

final stationRepositoryProvider = Provider<StationRepository>(
  (ref) => StationRepositoryImpl(
    StationRemoteDatasource(ref.watch(apiClientProvider)),
  ),
);

/// Live readings; polls again right after the address changes.
final liveStationServiceProvider = Provider<LiveStationService>((ref) {
  final service = LiveStationService(
    ref.watch(stationRepositoryProvider),
    ref.watch(homeScreenWidgetSinkProvider),
    interval: AppConfig.pollInterval,
  );
  final subscription = ref
      .watch(deviceAddressServiceProvider)
      .changes
      .listen((_) => unawaited(service.refresh()));
  ref.onDispose(() {
    unawaited(subscription.cancel());
    service.dispose();
  });
  return service;
});

final saveStationSettingsProvider = Provider<SaveStationSettings>(
  (ref) => SaveStationSettings(ref.watch(stationRepositoryProvider)),
);
