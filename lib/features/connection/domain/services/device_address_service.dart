import 'dart:async';

import 'package:home_assistance/core/error/failures.dart';

import '../repositories/device_address_repository.dart';

/// Current station address (host or host:port) and its changes.
class DeviceAddressService {
  DeviceAddressService(
    this._repository, {
    required String defaultAddress,
    required this._apiPath,
  }) : _address = defaultAddress;

  final DeviceAddressRepository _repository;
  final String _apiPath;
  final StreamController<String> _changes = StreamController.broadcast();

  String _address;

  String get address => _address;

  /// API root for the current address.
  String get baseUrl => 'http://$_address$_apiPath';

  /// Emits the new address after [setAddress].
  Stream<String> get changes => _changes.stream;

  /// Reads the saved address; keeps the default when there is none.
  Future<void> load() async {
    final saved = await _repository.load();
    if (saved != null && saved.isNotEmpty) _address = saved;
  }

  /// Normalizes and saves [raw]; throws [ValidationFailure] for a bad one.
  Future<void> setAddress(String raw) async {
    final next = normalize(raw, apiPath: _apiPath);
    if (next == _address) return;
    _address = next;
    await _repository.save(next);
    _changes.add(next);
  }

  void dispose() => unawaited(_changes.close());

  /// Strips the scheme, the API path and slashes from a typed address.
  static String normalize(String raw, {required String apiPath}) {
    var value = raw.trim().replaceFirst(RegExp('^https?://'), '');
    value = value.replaceAll(RegExp(r'/+$'), '');
    if (value.endsWith(apiPath)) {
      value = value.substring(0, value.length - apiPath.length);
    }
    value = value.replaceAll(RegExp(r'/+$'), '');
    if (value.isEmpty) {
      throw const ValidationFailure('Enter the station address');
    }
    if (value.contains(RegExp(r'[\s/]'))) {
      throw const ValidationFailure('Use a host name or IP, like meteo.local');
    }
    return value;
  }
}
