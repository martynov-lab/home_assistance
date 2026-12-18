/// Finds the station in the local network.
abstract interface class StationDiscovery {
  /// Station address (`host` or `host:port`); `null` when nothing answered.
  Future<String?> find();
}
