import 'package:flutter_test/flutter_test.dart';

import 'package:home_assistance/core/error/failures.dart';
import 'package:home_assistance/features/connection/domain/repositories/device_address_repository.dart';
import 'package:home_assistance/features/connection/domain/services/device_address_service.dart';

void main() {
  group('$DeviceAddressService', () {
    test('normalize strips the scheme, the API path and slashes', () {
      expect(
        DeviceAddressService.normalize(
          ' http://192.168.0.127/api/v1/ ',
          apiPath: '/api/v1',
        ),
        equals('192.168.0.127'),
      );
    });

    test('normalize keeps a port', () {
      expect(
        DeviceAddressService.normalize('meteo.local:8080', apiPath: '/api/v1'),
        equals('meteo.local:8080'),
      );
    });

    test('normalize rejects an empty address', () {
      expect(
        () => DeviceAddressService.normalize('  ', apiPath: '/api/v1'),
        throwsA(isA<ValidationFailure>()),
      );
    });

    test('setAddress saves, emits and changes the base URL', () async {
      final repository = _MemoryAddressRepository();
      final service = DeviceAddressService(
        repository,
        defaultAddress: 'meteo.local',
        apiPath: '/api/v1',
      );
      addTearDown(service.dispose);
      final emitted = <String>[];
      service.changes.listen(emitted.add);

      await service.setAddress('http://10.0.0.5');
      await pumpEventQueue();

      expect(repository.value, equals('10.0.0.5'));
      expect(emitted, equals(['10.0.0.5']));
      expect(service.baseUrl, equals('http://10.0.0.5/api/v1'));
    });

    test('load keeps the default when nothing is saved', () async {
      final service = DeviceAddressService(
        _MemoryAddressRepository(),
        defaultAddress: 'meteo.local',
        apiPath: '/api/v1',
      );
      addTearDown(service.dispose);

      await service.load();

      expect(service.address, equals('meteo.local'));
    });
  });
}

class _MemoryAddressRepository implements DeviceAddressRepository {
  String? value;

  @override
  Future<String?> load() async => value;

  @override
  Future<void> save(String address) async => value = address;
}
