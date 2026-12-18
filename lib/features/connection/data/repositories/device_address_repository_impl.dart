import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/repositories/device_address_repository.dart';

/// [DeviceAddressRepository] in shared preferences.
class DeviceAddressRepositoryImpl implements DeviceAddressRepository {
  const DeviceAddressRepositoryImpl(this._prefs);

  static const String _key = 'device_address';

  final SharedPreferences _prefs;

  @override
  Future<String?> load() async => _prefs.getString(_key);

  @override
  Future<void> save(String address) => _prefs.setString(_key, address);
}
