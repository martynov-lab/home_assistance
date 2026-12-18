import 'package:flutter/material.dart';

import 'package:home_assistance/theme/theme.dart';
import 'package:home_assistance/widgets/widgets.dart';

/// Online/offline chip with the age of the last reading.
class ConnectionStatus extends StatelessWidget {
  const ConnectionStatus({
    super.key,
    required this.online,
    required this.updatedLabel,
  });

  final bool online;

  /// "12 s ago"; `null` before the first reading.
  final String? updatedLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final updated = updatedLabel;
    return AppStatusChip(
      label: switch ((online, updated)) {
        (true, final String ago) => 'Live · $ago',
        (true, null) => 'Live',
        (false, final String ago) => 'Offline · $ago',
        (false, null) => 'Connecting…',
      },
      color: online ? colors.success : colors.text3,
      background: online ? colors.successSoft : colors.surface2,
    );
  }
}
