import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:home_assistance/core/config/app_config.dart';
import 'package:home_assistance/di/core_providers.dart';
import 'package:home_assistance/di/station_providers.dart';
import 'package:home_assistance/features/connection/data/discovery/nsd_station_discovery.dart';
import 'package:home_assistance/features/connection/data/repositories/device_address_repository_impl.dart';
import 'package:home_assistance/features/connection/domain/repositories/device_address_repository.dart';
import 'package:home_assistance/features/connection/domain/services/device_address_service.dart';
import 'package:home_assistance/features/connection/domain/services/station_rediscovery.dart';
import 'package:home_assistance/features/connection/domain/station_discovery.dart';

final deviceAddressRepositoryProvider = Provider<DeviceAddressRepository>(
  (ref) => DeviceAddressRepositoryImpl(ref.watch(sharedPreferencesProvider)),
);

/// `main()` calls `load()` before the first frame.
final deviceAddressServiceProvider = Provider<DeviceAddressService>((ref) {
  final service = DeviceAddressService(
    ref.watch(deviceAddressRepositoryProvider),
    defaultAddress: AppConfig.defaultDeviceAddress,
    apiPath: AppConfig.apiPath,
  );
  ref.onDispose(service.dispose);
  return service;
});

final stationDiscoveryProvider = Provider<StationDiscovery>(
  (ref) => const NsdStationDiscovery(),
);

/// Read once at startup: finds the station again when it stops answering.
final stationRediscoveryProvider = Provider<StationRediscovery>((ref) {
  final rediscovery = StationRediscovery(
    ref.watch(deviceAddressServiceProvider),
    ref.watch(stationDiscoveryProvider),
    ref.watch(liveStationServiceProvider).changes.map((s) => s.isOnline),
    cooldown: AppConfig.rediscoveryCooldown,
  );
  ref.onDispose(rediscovery.dispose);
  return rediscovery;
});
