import 'package:flutter/material.dart';

import 'package:home_assistance/theme/theme.dart';
import 'package:home_assistance/widgets/widgets.dart';

/// Station address field with a connect button.
class AddressForm extends StatelessWidget {
  const AddressForm({
    super.key,
    required this.controller,
    required this.error,
    required this.saving,
    required this.searching,
    required this.onSave,
    required this.onFind,
  });

  final TextEditingController controller;
  final String? error;
  final bool saving;

  /// An mDNS search is running.
  final bool searching;
  final VoidCallback onSave;
  final VoidCallback onFind;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final busy = saving || searching;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: controller,
            keyboardType: TextInputType.url,
            autocorrect: false,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => onSave(),
            decoration: InputDecoration(
              labelText: 'Station address',
              hintText: 'meteo.local or 192.168.0.127',
              errorText: error,
            ),
          ),
          const SizedBox(height: AppSpacing.s2),
          Text(
            'The phone must be on the same Wi-Fi network as the station.',
            style: AppText.caption.copyWith(color: colors.text3),
          ),
          const SizedBox(height: AppSpacing.s4),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: busy ? null : onFind,
                  icon: const Icon(Icons.wifi_find_rounded),
                  label: Text(searching ? 'Searching…' : 'Find'),
                ),
              ),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: FilledButton(
                  onPressed: busy ? null : onSave,
                  child: Text(saving ? 'Connecting…' : 'Connect'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
