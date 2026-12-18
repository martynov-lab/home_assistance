import 'dart:async';

import 'package:home_assistance/features/connection/domain/services/device_address_service.dart';

import '../home_screen_widget_sink.dart';

/// Keeps the home screen widget pointed at the current station address.
class WidgetAddressSync {
  WidgetAddressSync(this._addresses, this._widget) {
    unawaited(_push());
    _subscription = _addresses.changes.listen((_) => unawaited(_push()));
  }

  final DeviceAddressService _addresses;
  final HomeScreenWidgetSink _widget;
  late final StreamSubscription<String> _subscription;

  void dispose() => unawaited(_subscription.cancel());

  Future<void> _push() async {
    try {
      await _widget.setBaseUrl(_addresses.baseUrl);
    } on Exception {
      // The widget keeps polling the previous address.
    }
  }
}
