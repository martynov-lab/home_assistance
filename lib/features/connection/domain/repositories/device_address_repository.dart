/// Storage of the station address chosen by the user.
abstract interface class DeviceAddressRepository {
  /// `null` when nothing was saved yet.
  Future<String?> load();

  Future<void> save(String address);
}
