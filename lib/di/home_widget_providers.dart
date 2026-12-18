import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:home_assistance/di/connection_providers.dart';
import 'package:home_assistance/features/home_widget/data/android_home_screen_widget_sink.dart';
import 'package:home_assistance/features/home_widget/domain/home_screen_widget_sink.dart';
import 'package:home_assistance/features/home_widget/domain/services/widget_address_sync.dart';

final homeScreenWidgetSinkProvider = Provider<HomeScreenWidgetSink>(
  (ref) => const AndroidHomeScreenWidgetSink(),
);

/// Read once at startup to keep the widget address in sync.
final widgetAddressSyncProvider = Provider<WidgetAddressSync>((ref) {
  final sync = WidgetAddressSync(
    ref.watch(deviceAddressServiceProvider),
    ref.watch(homeScreenWidgetSinkProvider),
  );
  ref.onDispose(sync.dispose);
  return sync;
});
