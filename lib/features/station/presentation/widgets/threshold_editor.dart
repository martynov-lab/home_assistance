import 'package:flutter/material.dart';

import 'package:home_assistance/features/station/domain/entities/station_settings.dart';
import 'package:home_assistance/theme/theme.dart';

/// Range slider for the moderate and high CO2 thresholds.
class ThresholdEditor extends StatelessWidget {
  const ThresholdEditor({
    super.key,
    required this.values,
    required this.onChanged,
    required this.onSave,
  });

  /// Moderate (start) and high (end) thresholds, ppm.
  final RangeValues values;
  final ValueChanged<RangeValues>? onChanged;

  /// `null` while there is nothing to save.
  final VoidCallback? onSave;

  static const int _step = 50;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final moderate = values.start.round();
    final high = values.end.round();
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.s5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'CO₂ thresholds',
            style: AppText.title.copyWith(color: colors.text),
          ),
          const SizedBox(height: AppSpacing.s1),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'Moderate from $moderate',
                  style: TextStyle(color: colors.warning),
                ),
                const TextSpan(text: '  ·  '),
                TextSpan(
                  text: 'high from $high ppm',
                  style: TextStyle(color: colors.danger),
                ),
              ],
            ),
            style: AppText.label.copyWith(color: colors.text2),
          ),
          RangeSlider(
            values: values,
            min: StationSettings.minThreshold.toDouble(),
            max: StationSettings.maxThreshold.toDouble(),
            divisions:
                (StationSettings.maxThreshold - StationSettings.minThreshold) ~/
                _step,
            labels: RangeLabels('$moderate', '$high'),
            onChanged: onChanged,
          ),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton(
              onPressed: onSave,
              child: const Text('Save thresholds'),
            ),
          ),
        ],
      ),
    );
  }
}
