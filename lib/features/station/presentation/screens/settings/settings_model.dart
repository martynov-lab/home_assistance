import 'package:elementary/elementary.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:home_assistance/di/connection_providers.dart';
import 'package:home_assistance/di/core_providers.dart';
import 'package:home_assistance/di/station_providers.dart';
import 'package:home_assistance/features/connection/domain/services/device_address_service.dart';
import 'package:home_assistance/features/connection/domain/services/station_rediscovery.dart';
import 'package:home_assistance/features/station/domain/entities/device_info.dart';
import 'package:home_assistance/features/station/domain/entities/station_settings.dart';
import 'package:home_assistance/features/station/domain/repositories/station_repository.dart';
import 'package:home_assistance/features/station/domain/services/live_station_service.dart';
import 'package:home_assistance/features/station/domain/usecases/save_station_settings.dart';
import 'package:home_assistance/theme/theme.dart';

/// Address, station settings, commands and the app theme.
class SettingsModel extends ElementaryModel {
  SettingsModel(ProviderContainer container)
    : _addresses = container.read(deviceAddressServiceProvider),
      _rediscovery = container.read(stationRediscoveryProvider),
      _repository = container.read(stationRepositoryProvider),
      _saveSettings = container.read(saveStationSettingsProvider),
      _live = container.read(liveStationServiceProvider),
      _theme = container.read(themeControllerProvider);

  final DeviceAddressService _addresses;
  final StationRediscovery _rediscovery;
  final StationRepository _repository;
  final SaveStationSettings _saveSettings;
  final LiveStationService _live;
  final ThemeController _theme;

  String get address => _addresses.address;

  ValueListenable<ThemeMode> get themeMode => _theme;

  Future<void> setAddress(String raw) => _addresses.setAddress(raw);

  /// Looks the station up via mDNS; `null` when it was not found.
  Future<String?> findStation() => _rediscovery.findNow();

  Future<DeviceInfo> loadInfo() => _repository.fetchInfo();

  Future<StationSettings> loadSettings() => _repository.fetchSettings();

  /// Saves settings and refreshes live readings that depend on them.
  Future<StationSettings> saveSettings(StationSettings settings) async {
    final saved = await _saveSettings(settings);
    await _live.refresh();
    return saved;
  }

  Future<void> calibrateCo2() => _repository.calibrateCo2();

  Future<void> reboot() => _repository.reboot();

  Future<void> setThemeMode(ThemeMode mode) => _theme.setMode(mode);
}
