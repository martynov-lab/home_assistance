import 'package:flutter/material.dart';

import 'package:home_assistance/features/station/domain/entities/device_info.dart';

import '../formatting/time_format.dart';
import 'info_row.dart';
import 'settings_group.dart';

/// Identity, network and sensors of the connected station.
class DeviceInfoCard extends StatelessWidget {
  const DeviceInfoCard({super.key, required this.info});

  final DeviceInfo info;

  @override
  Widget build(BuildContext context) {
    final sensors = info.sensors;
    return SettingsGroup(
      children: [
        InfoRow(label: 'Device', value: info.id),
        InfoRow(label: 'Firmware', value: info.firmware),
        InfoRow(label: 'IP address', value: info.ip),
        InfoRow(label: 'Wi-Fi signal', value: '${info.rssi} dBm'),
        InfoRow(label: 'Uptime', value: formatUptime(info.uptime)),
        InfoRow(
          label: 'Sensors',
          value: [
            sensors.climate?.name.toUpperCase() ?? 'no climate sensor',
            sensors.co2Ok ? 'MH-Z19B' : 'CO₂ sensor offline',
            if (sensors.rtcOk) 'DS3231',
          ].join(' · '),
        ),
      ],
    );
  }
}
