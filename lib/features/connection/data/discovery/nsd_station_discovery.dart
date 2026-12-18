import 'dart:io';

import 'package:flutter/services.dart';

import '../../domain/station_discovery.dart';

/// [StationDiscovery] over Android NsdManager (`StationDiscovery.kt`).
class NsdStationDiscovery implements StationDiscovery {
  const NsdStationDiscovery();

  static const MethodChannel _channel = MethodChannel(
    'home_assistance/discovery',
  );

  /// How long to listen for the mDNS announcement.
  static const Duration _timeout = Duration(seconds: 5);

  @override
  Future<String?> find() async {
    if (!Platform.isAndroid) return null;
    try {
      return await _channel.invokeMethod<String>('discover', {
        'timeoutMs': _timeout.inMilliseconds,
      });
    } on PlatformException {
      return null;
    }
  }
}
