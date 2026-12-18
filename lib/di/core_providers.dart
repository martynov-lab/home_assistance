import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:home_assistance/core/network/api_client.dart';
import 'package:home_assistance/di/connection_providers.dart';
import 'package:home_assistance/theme/theme.dart';

/// `main()` overrides it with the loaded instance.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('Override in main()'),
);

/// One API client for the whole app; the base URL follows the saved address.
final apiClientProvider = Provider<ApiClient>((ref) {
  final addresses = ref.watch(deviceAddressServiceProvider);
  return ApiClient(baseUrl: () => addresses.baseUrl);
});

/// `main()` overrides it with an instance that has already read the saved
/// theme.
final themeControllerProvider = Provider<ThemeController>((ref) {
  final controller = ThemeController();
  unawaited(controller.restore());
  ref.onDispose(controller.dispose);
  return controller;
});
