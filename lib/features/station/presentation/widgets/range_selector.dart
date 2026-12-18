import 'package:flutter/material.dart';

import 'package:home_assistance/features/station/domain/entities/history_range.dart';

/// Switch between the last hour and the last day.
class RangeSelector extends StatelessWidget {
  const RangeSelector({
    super.key,
    required this.range,
    required this.onChanged,
  });

  final HistoryRange range;
  final ValueChanged<HistoryRange> onChanged;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<HistoryRange>(
      showSelectedIcon: false,
      segments: const [
        ButtonSegment(value: HistoryRange.hour, label: Text('Hour')),
        ButtonSegment(value: HistoryRange.day, label: Text('24 hours')),
      ],
      selected: {range},
      onSelectionChanged: (selection) => onChanged(selection.single),
    );
  }
}
