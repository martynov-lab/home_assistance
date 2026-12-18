import 'dart:async';

import 'package:elementary/elementary.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:home_assistance/core/async/async_state.dart';
import 'package:home_assistance/core/error/failures.dart';
import 'package:home_assistance/features/station/domain/entities/device_info.dart';
import 'package:home_assistance/features/station/domain/entities/station_settings.dart';
import 'package:home_assistance/widgets/widgets.dart';

import 'settings_model.dart';
import 'settings_page.dart';

SettingsWidgetModel settingsWidgetModelFactory(BuildContext context) =>
    SettingsWidgetModel(
      SettingsModel(ProviderScope.containerOf(context, listen: false)),
    );

/// Settings screen state: address form, station settings and commands.
class SettingsWidgetModel extends WidgetModel<SettingsPage, SettingsModel> {
  SettingsWidgetModel(super.model);

  late final TextEditingController addressController = TextEditingController(
    text: model.address,
  );
  final ValueNotifier<String?> _addressError = ValueNotifier(null);
  final ValueNotifier<bool> _connecting = ValueNotifier(false);
  final ValueNotifier<bool> _searching = ValueNotifier(false);
  final ValueNotifier<AsyncState<DeviceInfo>> _info = ValueNotifier(
    const AsyncPending(),
  );
  final ValueNotifier<AsyncState<StationSettings>> _settings = ValueNotifier(
    const AsyncPending(),
  );
  final ValueNotifier<RangeValues?> _thresholds = ValueNotifier(null);
  final ValueNotifier<bool> _busy = ValueNotifier(false);

  ValueListenable<String?> get addressError => _addressError;
  ValueListenable<bool> get connecting => _connecting;

  /// The station is being looked up in the network.
  ValueListenable<bool> get searching => _searching;
  ValueListenable<AsyncState<DeviceInfo>> get info => _info;
  ValueListenable<AsyncState<StationSettings>> get settings => _settings;

  /// Thresholds as shown on the slider, saved or not.
  ValueListenable<RangeValues?> get thresholds => _thresholds;

  /// A station command is running.
  ValueListenable<bool> get busy => _busy;
  ValueListenable<ThemeMode> get themeMode => model.themeMode;

  /// The slider differs from what the station stores.
  bool get thresholdsChanged => switch ((_settings.value, _thresholds.value)) {
    (AsyncReady(:final value), final RangeValues draft) =>
      draft.start.round() != value.co2Yellow ||
          draft.end.round() != value.co2Red,
    _ => false,
  };

  @override
  void initWidgetModel() {
    super.initWidgetModel();
    unawaited(reload());
  }

  void retry() => unawaited(reload());

  Future<void> reload() async {
    _info.value = const AsyncPending();
    _settings.value = const AsyncPending();
    final results = await Future.wait([
      AsyncState.guard(model.loadInfo),
      AsyncState.guard(model.loadSettings),
    ]);
    _info.value = results[0] as AsyncState<DeviceInfo>;
    _applySettings(results[1] as AsyncState<StationSettings>);
  }

  void connect() => unawaited(_connect());

  Future<void> _connect() async {
    _addressError.value = null;
    _connecting.value = true;
    try {
      await model.setAddress(addressController.text);
      addressController.text = model.address;
      await reload();
    } on ValidationFailure catch (failure) {
      _addressError.value = failure.message;
    } finally {
      _connecting.value = false;
    }
  }

  void findStation() => unawaited(_findStation());

  Future<void> _findStation() async {
    _addressError.value = null;
    _searching.value = true;
    try {
      final found = await model.findStation();
      if (found == null) {
        _addressError.value = 'Station not found on this Wi-Fi network';
        return;
      }
      addressController.text = model.address;
      await reload();
    } finally {
      _searching.value = false;
    }
  }

  void setLed(bool enabled) =>
      unawaited(_update((settings) => settings.copyWith(ledEnabled: enabled)));

  void setAbc(bool enabled) =>
      unawaited(_update((settings) => settings.copyWith(co2Abc: enabled)));

  void changeThresholds(RangeValues values) => _thresholds.value = values;

  void saveThresholds() {
    final draft = _thresholds.value;
    if (draft == null) return;
    unawaited(
      _update(
        (settings) => settings.copyWith(
          co2Yellow: draft.start.round(),
          co2Red: draft.end.round(),
        ),
        done: 'Thresholds saved',
      ),
    );
  }

  void calibrateCo2() => unawaited(_calibrateCo2());

  Future<void> _calibrateCo2() async {
    final confirmed = await AppConfirmDialog.show(
      context,
      title: 'Calibrate CO₂ sensor?',
      message:
          'The sensor will treat the current air as 400 ppm. Keep the station '
          'outdoors or at an open window for at least 20 minutes first.',
      confirmLabel: 'Calibrate',
    );
    if (!confirmed) return;
    await _run(model.calibrateCo2, done: 'Calibration command sent');
  }

  void reboot() => unawaited(_reboot());

  Future<void> _reboot() async {
    final confirmed = await AppConfirmDialog.show(
      context,
      title: 'Reboot the station?',
      message: 'History kept in memory will be lost.',
      confirmLabel: 'Reboot',
    );
    if (!confirmed) return;
    await _run(model.reboot, done: 'The station is rebooting');
  }

  void setThemeMode(ThemeMode mode) => unawaited(model.setThemeMode(mode));

  /// Failure text for the error card.
  String errorText(Object error) => switch (error) {
    final Failure failure => failure.message,
    _ => 'Something went wrong',
  };

  Future<void> _update(
    StationSettings Function(StationSettings) change, {
    String? done,
  }) async {
    if (_settings.value case AsyncReady(:final value)) {
      await _run(() async {
        _applySettings(AsyncReady(await model.saveSettings(change(value))));
      }, done: done);
    }
  }

  /// Runs a station command with the busy flag and a result snackbar.
  Future<void> _run(Future<void> Function() command, {String? done}) async {
    _busy.value = true;
    try {
      await command();
      if (done != null) _showMessage(done);
    } on Failure catch (failure) {
      _showMessage(failure.message);
    } finally {
      _busy.value = false;
    }
  }

  void _applySettings(AsyncState<StationSettings> state) {
    _settings.value = state;
    if (state case AsyncReady(:final value)) {
      _thresholds.value = RangeValues(
        value.co2Yellow.toDouble(),
        value.co2Red.toDouble(),
      );
    }
  }

  void _showMessage(String text) {
    if (!isMounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  void dispose() {
    addressController.dispose();
    _addressError.dispose();
    _connecting.dispose();
    _searching.dispose();
    _info.dispose();
    _settings.dispose();
    _thresholds.dispose();
    _busy.dispose();
    super.dispose();
  }
}
