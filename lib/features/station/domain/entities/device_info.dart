import 'sensor_status.dart';

/// Identity and network state of the station.
class DeviceInfo {
  const DeviceInfo({
    required this.id,
    required this.name,
    required this.firmware,
    required this.ip,
    required this.mac,
    required this.rssi,
    required this.uptime,
    required this.timeValid,
    required this.sensors,
  });

  final String id;
  final String name;
  final String firmware;
  final String ip;
  final String mac;

  /// Wi-Fi signal in dBm.
  final int rssi;
  final Duration uptime;

  /// The station clock is set.
  final bool timeValid;
  final SensorStatus sensors;
}
