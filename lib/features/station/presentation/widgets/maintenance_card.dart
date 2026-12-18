import 'package:flutter/material.dart';

import 'action_row.dart';
import 'settings_group.dart';

/// CO2 calibration and reboot commands.
class MaintenanceCard extends StatelessWidget {
  const MaintenanceCard({
    super.key,
    required this.enabled,
    required this.onCalibrate,
    required this.onReboot,
  });

  final bool enabled;
  final VoidCallback onCalibrate;
  final VoidCallback onReboot;

  @override
  Widget build(BuildContext context) {
    return SettingsGroup(
      children: [
        ActionRow(
          icon: Icons.tune_rounded,
          title: 'Calibrate CO₂ sensor',
          subtitle: 'Sets fresh outdoor air as 400 ppm',
          onTap: enabled ? onCalibrate : null,
        ),
        ActionRow(
          icon: Icons.restart_alt_rounded,
          title: 'Reboot station',
          subtitle: 'Clears the history kept in memory',
          onTap: enabled ? onReboot : null,
          destructive: true,
        ),
      ],
    );
  }
}
