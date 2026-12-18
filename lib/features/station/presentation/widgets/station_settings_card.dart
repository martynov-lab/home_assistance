import 'package:flutter/material.dart';

import 'package:home_assistance/features/station/domain/entities/station_settings.dart';

import 'settings_group.dart';
import 'switch_row.dart';
import 'threshold_editor.dart';

/// LED, auto-calibration and CO2 thresholds stored on the station.
class StationSettingsCard extends StatelessWidget {
  const StationSettingsCard({
    super.key,
    required this.settings,
    required this.thresholds,
    required this.enabled,
    required this.canSaveThresholds,
    required this.onLedChanged,
    required this.onAbcChanged,
    required this.onThresholdsChanged,
    required this.onSaveThresholds,
  });

  final StationSettings settings;
  final RangeValues thresholds;

  /// `false` while a command runs.
  final bool enabled;
  final bool canSaveThresholds;
  final ValueChanged<bool> onLedChanged;
  final ValueChanged<bool> onAbcChanged;
  final ValueChanged<RangeValues> onThresholdsChanged;
  final VoidCallback onSaveThresholds;

  @override
  Widget build(BuildContext context) {
    return SettingsGroup(
      children: [
        SwitchRow(
          title: 'CO₂ indicator light',
          subtitle: 'RGB LED on the station shows the air quality',
          value: settings.ledEnabled,
          onChanged: enabled ? onLedChanged : null,
        ),
        SwitchRow(
          title: 'Auto-calibration',
          subtitle: 'Needs the room aired at least once a day',
          value: settings.co2Abc,
          onChanged: enabled ? onAbcChanged : null,
        ),
        ThresholdEditor(
          values: thresholds,
          onChanged: enabled ? onThresholdsChanged : null,
          onSave: enabled && canSaveThresholds ? onSaveThresholds : null,
        ),
      ],
    );
  }
}
