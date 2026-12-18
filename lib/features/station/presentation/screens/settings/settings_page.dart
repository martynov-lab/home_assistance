import 'package:elementary/elementary.dart';
import 'package:flutter/material.dart';

import 'package:home_assistance/core/async/async_state.dart';
import 'package:home_assistance/theme/theme.dart';
import 'package:home_assistance/widgets/widgets.dart';

import '../../widgets/address_form.dart';
import '../../widgets/device_info_card.dart';
import '../../widgets/loading_placeholder.dart';
import '../../widgets/maintenance_card.dart';
import '../../widgets/station_settings_card.dart';
import '../../widgets/theme_mode_selector.dart';
import 'settings_wm.dart';

/// Station address, station settings, commands and the app theme.
class SettingsPage extends ElementaryWidget<SettingsWidgetModel> {
  const SettingsPage({super.key}) : super(settingsWidgetModelFactory);

  static const routePath = '/settings';

  @override
  Widget build(SettingsWidgetModel wm) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        wm.addressError,
        wm.connecting,
        wm.searching,
        wm.info,
        wm.settings,
        wm.thresholds,
        wm.busy,
        wm.themeMode,
      ]),
      builder: (context, _) {
        final online = wm.info.value is AsyncReady;
        final thresholds = wm.thresholds.value;
        return AppPage(
          title: 'Settings',
          onRefresh: wm.reload,
          children: [
            const AppSectionHeader('Connection'),
            AddressForm(
              controller: wm.addressController,
              error: wm.addressError.value,
              saving: wm.connecting.value,
              searching: wm.searching.value,
              onSave: wm.connect,
              onFind: wm.findStation,
            ),
            const SizedBox(height: AppSpacing.s3),
            switch (wm.info.value) {
              AsyncReady(:final value) => DeviceInfoCard(info: value),
              AsyncFailed(:final error) => AppErrorView(
                title: 'Station is not reachable',
                message: wm.errorText(error),
                onRetry: wm.retry,
              ),
              AsyncPending() => const LoadingPlaceholder(),
            },
            const AppSectionHeader('Station'),
            switch (wm.settings.value) {
              AsyncReady(:final value) when thresholds != null =>
                StationSettingsCard(
                  settings: value,
                  thresholds: thresholds,
                  enabled: !wm.busy.value,
                  canSaveThresholds: wm.thresholdsChanged,
                  onLedChanged: wm.setLed,
                  onAbcChanged: wm.setAbc,
                  onThresholdsChanged: wm.changeThresholds,
                  onSaveThresholds: wm.saveThresholds,
                ),
              AsyncPending() => const LoadingPlaceholder(),
              _ => const SizedBox.shrink(),
            },
            const AppSectionHeader('Maintenance'),
            MaintenanceCard(
              enabled: online && !wm.busy.value,
              onCalibrate: wm.calibrateCo2,
              onReboot: wm.reboot,
            ),
            const AppSectionHeader('Appearance'),
            ThemeModeSelector(
              mode: wm.themeMode.value,
              onChanged: wm.setThemeMode,
            ),
          ],
        );
      },
    );
  }
}
