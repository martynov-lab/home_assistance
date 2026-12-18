import 'dart:async';

import '../station_discovery.dart';
import 'device_address_service.dart';

/// Looks the station up in the network and switches to the found address.
class StationRediscovery {
  StationRediscovery(
    this._addresses,
    this._discovery,
    Stream<bool> reachability, {
    required this._cooldown,
    this._now = DateTime.now,
  }) {
    _subscription = reachability.listen((online) {
      if (!online) unawaited(_recover());
    });
  }

  final DeviceAddressService _addresses;
  final StationDiscovery _discovery;
  final Duration _cooldown;
  final DateTime Function() _now;
  late final StreamSubscription<bool> _subscription;

  Future<String?>? _searching;
  DateTime? _lastAttempt;

  /// Searches now; returns the found address, which is already applied.
  Future<String?> findNow() =>
      _searching ??= _search().whenComplete(() => _searching = null);

  void dispose() => unawaited(_subscription.cancel());

  /// Automatic search after a failed poll, at most once per cooldown.
  Future<void> _recover() async {
    final last = _lastAttempt;
    if (last != null && _now().difference(last) < _cooldown) return;
    await findNow();
  }

  Future<String?> _search() async {
    _lastAttempt = _now();
    final found = await _discovery.find();
    if (found != null) await _addresses.setAddress(found);
    return found;
  }
}
