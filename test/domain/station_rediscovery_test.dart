import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

import 'package:home_assistance/features/connection/domain/repositories/device_address_repository.dart';
import 'package:home_assistance/features/connection/domain/services/device_address_service.dart';
import 'package:home_assistance/features/connection/domain/services/station_rediscovery.dart';
import 'package:home_assistance/features/connection/domain/station_discovery.dart';

void main() {
  group('$StationRediscovery', () {
    late StreamController<bool> reachability;
    late DeviceAddressService addresses;
    late _FakeDiscovery discovery;
    late DateTime now;
    late StationRediscovery rediscovery;

    setUp(() {
      reachability = StreamController<bool>();
      addresses = DeviceAddressService(
        _MemoryAddressRepository(),
        defaultAddress: 'meteo.local',
        apiPath: '/api/v1',
      );
      discovery = _FakeDiscovery('192.168.0.127');
      now = DateTime(2026, 12, 17, 12);
      rediscovery = StationRediscovery(
        addresses,
        discovery,
        reachability.stream,
        cooldown: const Duration(minutes: 1),
        now: () => now,
      );
      addTearDown(() {
        rediscovery.dispose();
        addresses.dispose();
        return reachability.close();
      });
    });

    test('switches to the found address when the station drops', () async {
      reachability.add(false);
      await pumpEventQueue();

      expect(addresses.address, equals('192.168.0.127'));
    });

    test('does not search while the station answers', () async {
      reachability.add(true);
      await pumpEventQueue();

      expect(discovery.calls, equals(0));
    });

    test('searches again only after the cooldown', () async {
      reachability
        ..add(false)
        ..add(false);
      await pumpEventQueue();
      reachability.add(false);
      await pumpEventQueue();

      expect(discovery.calls, equals(1));

      now = now.add(const Duration(minutes: 2));
      reachability.add(false);
      await pumpEventQueue();

      expect(discovery.calls, equals(2));
    });

    test('findNow keeps the address when nothing answers', () async {
      discovery.result = null;

      final found = await rediscovery.findNow();

      expect(found, isNull);
      expect(addresses.address, equals('meteo.local'));
    });
  });
}

class _FakeDiscovery implements StationDiscovery {
  _FakeDiscovery(this.result);

  String? result;
  int calls = 0;

  @override
  Future<String?> find() async {
    calls++;
    return result;
  }
}

class _MemoryAddressRepository implements DeviceAddressRepository {
  String? value;

  @override
  Future<String?> load() async => value;

  @override
  Future<void> save(String address) async => value = address;
}
